"""Translate LLVM assembly and apply verified GAS macro rewrites."""
import os
import pathlib
import re
import subprocess
import sys
import tempfile


def strip_debug(source: str) -> str:
    # Keep CFI for stack walking. The original LLVM output retains its DWARF.
    lines = []
    debug_section = False
    for line in source.splitlines():
        directive = line.lstrip()
        if re.match(r'\.section\s+', directive):
            section = directive.split(None, 1)[1].split(",", 1)[0].strip('"')
            debug_section = section.startswith(".debug_")
        if directive.startswith(".ident"):
            debug_section = False
        if not debug_section and not re.match(r'\.(?:loc\s|file\s+\d+\s)', directive):
            lines.append(line.rstrip())
    return "\n".join(lines) + "\n"


def undefined_symbols(source: str) -> set[str]:
    with tempfile.TemporaryDirectory(prefix="asmr-import-") as tmp:
        obj = pathlib.Path(tmp) / "kernel.o"
        subprocess.run(
            ["as", "--fatal-warnings", "-o", str(obj), "-"],
            input=source, text=True, check=True,
        )
        output = subprocess.check_output(["nm", "-u", str(obj)], text=True)
    return {line.split()[-1] for line in output.splitlines() if line.strip()}


def main() -> None:
    package, raw, destination = sys.argv[1:]
    source = strip_debug(pathlib.Path(raw).read_text())
    source = re.sub(
        r"^[ \t]*\.prefalign[ \t]+(\d+),[ \t]*\.L\w+,[ \t]*nop[ \t]*$",
        r"\t.p2align\t\1", source, flags=re.MULTILINE,
    )
    source = re.sub(r"^\t", "    ", source, flags=re.MULTILINE)
    source = re.sub(r"^\.Lfunc_begin[0-9]+:\n", "", source, flags=re.MULTILINE)
    imports = undefined_symbols(source)
    imports.discard("_GLOBAL_OFFSET_TABLE_")  # ELF linker-provided pseudo-symbol.
    memory_symbols = {"memcpy": "mem_memcpy", "memset": "mem_memset"}
    unsupported = imports - memory_symbols.keys()
    if unsupported:
        raise SystemExit(f"{package}: unexpected undefined symbols {sorted(unsupported)}")
    for symbol in sorted(imports):
        source = re.sub(
            rf"^([ \t]*(?:callq?|jmpq?)[ \t]+\*?){re.escape(symbol)}"
            r"(@GOTPCREL|@PLT)?(?=[( \t\n]|$)",
            lambda match: f"{match[1]}{memory_symbols[symbol]}"
            + ("@GOTPCREL" if match[2] == "@GOTPCREL" else ""),
            source, flags=re.MULTILINE,
        )
    remaining = undefined_symbols(source) - {"_GLOBAL_OFFSET_TABLE_"}
    expected = {memory_symbols[symbol] for symbol in imports}
    if remaining != expected:
        raise SystemExit(f"{package}: unexpected memory references {sorted(remaining ^ expected)}")
    api = pathlib.Path("include", package, "api.inc").read_text()
    contracts = dict(re.findall(r"^\.extern[ \t]+(\w+)[ \t]+#[ \t]+(in: .+)$", api, re.M))
    exports = set(re.findall(r"^[ \t]*\.globl[ \t]+(\w+)$", source, re.M))
    if exports != contracts.keys():
        raise SystemExit(f"{package}: API differs from exported symbols {sorted(exports ^ contracts.keys())}")
    c_header = pathlib.Path("include", package, f"{package}.h").read_text()
    prototypes = set(re.findall(rf"^\w+[ \t]+({re.escape(package)}_\w+)[ \t]*\(", c_header, re.M))
    if prototypes != exports:
        raise SystemExit(f"{package}: C prototypes differ from exported symbols {sorted(exports ^ prototypes)}")
    for symbol, contract in contracts.items():
        source = source.replace(f"\n{symbol}:\n", f"\n{symbol}: # asmr-api: {contract}\n")
    header = (
        f"# Generated from reference/ with tools/export.sh.\n"
        "# The reference toolchain and upstream commits are recorded in README.md and Cargo.lock.\n"
        "# SPDX-FileCopyrightText: 2026 LIghtJUNction (assembly adaptation)\n"
    )
    rules = ["--tables", "--only-rule", "irp_quad"]
    header += pathlib.Path("tools/blake3-mix.inc.in").read_text() + "\n"
    rules.append("--local")
    for name in (
        "b3_mix_half", "b3_add_xor_rol", "b3_vec_rol", "b3_vec_rol_left_first",
        "b3_add_shuffled_xor", "b3_vec_xor_rol", "b3_compress_block",
        "b3_shuffled_xor", "b3_masked_xor", "b3_copy_xor_rol", "b3_save_xor_rol",
        "b3_vec_xor_rol_swapped_or",
        "b3_vec_add_xor", "b3_vec_add2_xor", "b3_vec_load_add_xor", "b3_vec_spill_add_xor",
        "b3_avx_shuffle_xor", "b3_avx_add_shuffle_xor", "b3_avx_add_store", "b3_avx_shuffle_add_xor",
        "b3_load4", "b3_store4", "b3_unpack_dq", "b3_unpack_qdq", "b3_add2_permute", "b3_add2_copy",
    ):
        rules.extend(["--only-rule", name])
    destination = pathlib.Path(destination)
    with tempfile.TemporaryDirectory(prefix=".import-", dir=destination.parent) as directory:
        candidate = pathlib.Path(directory) / destination.name
        candidate.write_text(header + source)
        command = [os.environ.get("GAS_MACRO", "gas-macro"), "apply", candidate, "--net-positive"]
        subprocess.run([*command, "--globals", "--only-rule", "globl_list"], check=True)
        subprocess.run(
            [*command, "--comments", *rules],
            check=True,
        )
        subprocess.run([*command, "--rust-call-aliases", "--only-rule", "rust_call_aliases"], check=True)
        subprocess.run([*command, "--rust-declarations", "--only-rule", "rust_declarations"], check=True)
        subprocess.run([*command, "--data-runs", "--only-rule", "integer_data_runs"], check=True)
        subprocess.run([*command, "--repeat-data", "--only-rule", "repeated_data"], check=True)
        subprocess.run([*command, "--cfi-runs", "--only-rule", "cfi_runs"], check=True)
        subprocess.run([*command, "--cfi-runs", "--only-rule", "cfi_stack"], check=True)
        candidate.replace(destination)


if __name__ == "__main__":
    main()
