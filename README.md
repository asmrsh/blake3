# blake3

<!-- readmeter:views -->
![README](https://github.com/LIghtJUNction/gh-readmeter/releases/download/portfolio-readmeters/repo-1483952018.gif)![README views (estimated)](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapi.github.com%2Frepos%2FLIghtJUNction%2Fgh-readmeter%2Freleases%2Fassets%2F872186771&query=%24.download_count&label=README%20%E6%9F%A5%E7%9C%8B%E6%AC%A1%E6%95%B0%EF%BC%88%E4%BC%B0%E7%AE%97%EF%BC%89&style=flat-square&labelColor=24292f&color=087f70)
<!-- /readmeter:views -->

BLAKE3 one-shot hashing, keyed hashing and extendable output. Linux x86-64 SysV static library for ASMR from [upstream Rust source](https://github.com/BLAKE3-team/BLAKE3/tree/3d2992d47ca48a023da9f20dd458d1dadc3ab895) (1.8.9).

The upstream pure Rust implementation retains runtime SIMD selection. The assembly uses verified GAS macros for scalar and SIMD mixing and full-block compression calls. The source checkout imports only `mem_memcpy` and `mem_memset` from Mem. C declarations are in [`include/blake3/blake3.h`](include/blake3/blake3.h). In GNU assembly, include `blake3/api.inc`.

### Public API

The installed GAS header contains register contracts and the installed C header supports C and C++. Status or size constants are declared in both headers where applicable. After the sparse index is published, inspect contracts with `asmr reuse api blake3::blake3_hash` or import individual exports with `asmr reuse add blake3::blake3_hash`.

## Build and verify

```sh
asmr sync
asmr build --release
./tools/check.sh
```

The build consumes the checked-in assembly. When linking from the source checkout, pass `build/libblake3.a` followed by `.asmr/lib/libasmr-reuse.a`. The check script uses ASFF 0.6.3 or later and compares every exported entry against the pinned Rust dependency in [Cargo.lock](Cargo.lock). Use `ASMR` and `ASFF` to select local executables.

Run `./tools/export.sh` to regenerate [`src/blake3.s`](src/blake3.s) from [`reference/lib.rs`](reference/lib.rs). The baseline uses rustc 1.100.0, LLVM 23.1.5, opt-level 3, fat LTO and the generic x86-64 target. Export also needs [gas-macro](https://github.com/asmrsh/gas-macros), selectable with `GAS_MACRO`. Raw compiler assembly is saved as `.work/llvm/*.s.raw`. Run `asmr api src` to inspect the public register contracts.

## Release

`./tools/release.py` includes the two pinned Mem objects in the whole-package static archive and checks a cold import with a libc-free link and run. Add `--registry-checkout /path/to/asmr-index` to run the official offline verifier and `--out .work/release` to write the release asset and index entry. The declared repository is `asmrsh/blake3`, and each release uses its own version tag.

Use the ASMR publisher to prepare sparse exports from this checkout. Use the repository tag in the release URL and upload the generated assets before publishing their index records.

```sh
python3 /path/to/asmr/scripts/publish-reuse.py --compress --bundle --out .work/reuse \
  --url 'https://github.com/asmrsh/{package}/releases/download/v{version}/{asset}' .
```

## License

The project adaptation and tooling are [MIT-licensed](LICENSE), copyright 2026 LIghtJUNction. Upstream and transitive license notices are in [`licenses/`](licenses/).
