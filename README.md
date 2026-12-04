# blake3

BLAKE3 one-shot hashing, keyed hashing and extendable output. Linux x86-64 SysV static library for ASMR from [upstream Rust source](https://github.com/BLAKE3-team/BLAKE3/tree/3d2992d47ca48a023da9f20dd458d1dadc3ab895) (1.8.9).

The upstream pure Rust implementation retains runtime SIMD selection. The assembly uses verified GAS macros for repeated scalar mixing and private memory helpers. C declarations are in [`include/blake3/blake3.h`](include/blake3/blake3.h). In GNU assembly, include `blake3/api.inc`.

## Build and verify

```sh
asmr sync
asmr build --release
./tools/check.sh
```

The build consumes the checked-in assembly. The check script uses ASFF 0.6.3 or later and compares every exported entry against the pinned Rust dependency in [Cargo.lock](Cargo.lock). Use `ASMR` and `ASFF` to select local executables.

Run `./tools/export.sh` to regenerate [`src/blake3.s`](src/blake3.s) from [`reference/lib.rs`](reference/lib.rs). The baseline uses rustc 1.100.0, LLVM 23.1.5, opt-level 3, fat LTO and the generic x86-64 target. Export also needs [gas-macro](https://github.com/asmrsh/gas-macros), selectable with `GAS_MACRO`. Original compiler output goes to `.work/llvm/`.

## Release

`./tools/release.py` checks a cold package import and a libc-free link and run. Add `--registry-checkout /path/to/asmr-index` to run the official offline verifier and `--out .work/release` to write the release asset and index entry. The declared repository is `asmrsh/blake3`, and each release uses its own version tag.

## License

The project adaptation and tooling are [MIT-licensed](LICENSE), copyright 2026 LIghtJUNction. Upstream and transitive license notices are in [`licenses/`](licenses/).
