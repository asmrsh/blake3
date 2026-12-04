#!/usr/bin/env python3
"""Build this package and verify its release with a cold ASMR consumer."""
import argparse
import gzip
import hashlib
import io
import json
import os
from pathlib import Path
import runpy
import shutil
import subprocess
import tarfile
import tempfile
import tomllib

ROOT = Path(__file__).resolve().parent.parent


def release(manifest, directory):
    package = manifest["package"]
    name, version = package["name"], package["version"]
    asset = f"{name}-{version}.tar.gz"
    library = ROOT / "build" / f"lib{name}.a"
    if not library.read_bytes().startswith(b"!<arch>\n"):
        raise SystemExit(f"{library}: expected a standalone static archive")
    # Whole-package consumers still get a single archive. The sparse publisher
    # uses the original objects and records the Mem exports as dependencies.
    (directory / "package.a").symlink_to(library)
    (directory / "reuse.a").symlink_to(ROOT / ".asmr/lib/libasmr-reuse.a")
    subprocess.run(["ar", "-M"], cwd=directory, text=True, check=True,
                   input="create release.a\naddlib reuse.a\naddlib package.a\nsave\nend\n")
    files = {path: ROOT / path for path in (
        "LICENSE", "README.md", "api.inc", "asmr.lock", "asmr.reuse.lock", "asmr.toml",
    )}
    files[f"lib/{library.name}"] = directory / "release.a"
    for folder in ("include", "src", "licenses"):
        files.update({p.relative_to(ROOT).as_posix(): p
                      for p in (ROOT / folder).rglob("*") if p.is_file()})
    buffer = io.BytesIO()
    with gzip.GzipFile(fileobj=buffer, mode="wb", mtime=0) as compressed:
        with tarfile.open(fileobj=compressed, mode="w|") as archive:
            for path, source in sorted(files.items()):
                contents = source.read_bytes()
                member = tarfile.TarInfo(path)
                member.mode = 0o644
                member.size = len(contents)
                archive.addfile(member, io.BytesIO(contents))
    data = buffer.getvalue()
    url = f'{package["repository"]}/releases/download/v{version}/{asset}'
    digest = hashlib.sha256(data).hexdigest()
    entry = {
        "name": name, "vers": version, "kind": package["kind"], "desc": package["description"],
        "os": package["os"], "arch": package["arch"], "abi": package["abi"],
        "asm": package["assembler"], "prefix": package["symbol_prefix"],
        "license": package["license"], "repo": package["repository"],
        "deps": manifest["dependencies"] | manifest.get("release", {}).get("dependencies", {}),
        "dl": url, "cksum": digest, "dist": {"url": url, "sha256": digest, "size": len(data)},
    }
    return asset, data, entry


def write_entry(path, entry):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(entry, separators=(",", ":")) + "\n")


def cold_import(asmr, directory, shard, asset, data, entry):
    name, version = entry["name"], entry["vers"]
    archive = directory / asset
    archive.write_bytes(data)
    index = directory / "index"
    local_entry = dict(entry, dl=archive.as_uri())
    del local_entry["dist"]
    write_entry(index / shard, local_entry)
    consumer = directory / "consumer"
    consumer.mkdir()
    (consumer / "asmr.toml").write_text(
        f'[package]\nname = "release-check"\nversion = "0.1.0"\n'
        f'[dependencies]\n{name} = "^{version}"\n'
    )
    home = directory / "home"
    home.mkdir()
    env = dict(os.environ, ASMR_INDEX=index.as_uri(), HOME=str(home), XDG_CACHE_HOME=str(home / "cache"))
    subprocess.run([asmr, "sync"], cwd=consumer, env=env, check=True, timeout=30)
    locked = tomllib.loads((consumer / "asmr.lock").read_text())["pkg"][name]
    if (locked["version"], locked["cksum"]) != (version, entry["cksum"]):
        raise SystemExit("consumer locked a different release")
    projection = consumer / ".asmr"
    includes = projection / "include"
    subprocess.run(["as", "--fatal-warnings", "-I", includes, "-o", os.devnull, "-"],
                   input=f'.include "{name}/api.inc"\n', text=True, check=True)
    app = consumer / "check"
    subprocess.run(["cc", "-O2", "-ffreestanding", "-fno-stack-protector",
                    "-nostdlib", "-static", "-no-pie", "-I", includes,
                    ROOT / "reference/start.S", ROOT / "reference/smoke.c",
                    projection / "lib" / f"lib{name}.a",
                    "-o", app], check=True, timeout=30)
    subprocess.run([app], check=True, timeout=30)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, help="write the verified asset and index entry")
    parser.add_argument("--registry-checkout", type=Path, help="run asmr-index's offline verifier")
    args = parser.parse_args()
    asmr = shutil.which(os.environ.get("ASMR", "asmr"))
    if not asmr:
        parser.error("asmr executable not found")
    asmr = str(Path(asmr).resolve())
    manifest = tomllib.loads((ROOT / "asmr.toml").read_text())
    for command in (["sync"], ["build", "--release"]):
        subprocess.run([asmr, *command], cwd=ROOT, check=True)
    with tempfile.TemporaryDirectory(prefix="asmr-release-archive-") as temporary:
        asset, data, entry = release(manifest, Path(temporary))
    name = entry["name"]
    shard = f"{name[:2]}/{name[2:4]}/{name}"
    if args.registry_checkout:
        verifier = runpy.run_path(str(args.registry_checkout / "scripts/verify_pr.py"))
        verifier["verify_file"](shard, None, [entry], {}, "", "", skip_network=True)
        with tarfile.open(fileobj=io.BytesIO(data), mode="r:gz") as archive:
            verifier["verify_manifest"](archive, entry)
    with tempfile.TemporaryDirectory(prefix="asmr-release-check-") as temporary:
        cold_import(asmr, Path(temporary), shard, asset, data, entry)
    if args.out:
        args.out.mkdir(parents=True, exist_ok=True)
        (args.out / asset).write_bytes(data)
        write_entry(args.out / "index" / shard, entry)
    print(f'{asset}  {entry["cksum"]}  {shard}')
    print("Verified fresh ASMR import and libc-free link/run.")


if __name__ == "__main__":
    main()
