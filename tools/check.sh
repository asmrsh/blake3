#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

name=$(python3 -c 'import tomllib; print(tomllib.load(open("asmr.toml", "rb"))["package"]["name"])')
asmr_bin=$(realpath "$(command -v "${ASMR:-asmr}")")
asff_bin=$(realpath "$(command -v "${ASFF:-asff}")")
"$asff_bin" check src
"$asff_bin" check include
"$asff_bin" check api.inc
"$asff_bin" format --check api.inc
"$asff_bin" format --check include
if (( $(wc -c < "src/$name.s") < 262144 )); then
    "$asff_bin" format --check src
else
    # ASFF 0.6.x format checks lines independently and reads up to 256 KiB per file.
    work=$(mktemp -d)
    trap 'rm -rf -- "$work"' EXIT
    split --line-bytes=128K --additional-suffix=.s "src/$name.s" "$work/part-"
    "$asff_bin" format --check "$work"
fi

"$asmr_bin" sync
ASMR_ASFF="$asff_bin" "$asmr_bin" build --release
target_dir=$(cargo metadata --locked --no-deps --format-version 1 |
    python3 -c 'import json,sys; print(json.load(sys.stdin)["target_directory"])')
if [[ "$target_dir" == /var/tmp/project-z-cargo-target ]]; then
    exec 9>"$target_dir/.project-z-cargo-owner.lock"
    flock 9
fi

# Cargo does not otherwise track changes to archives passed via rustc flags.
env ASMR_VERIFY_LINK="$(sha256sum "build/lib$name.a" .asmr/lib/libasmr-reuse.a)" \
    cargo rustc --locked --release --bin "verify-$name" -- \
    -L "native=$PWD/build" -L "native=$PWD/.asmr/lib" -l "static=$name" -l static=asmr-reuse
"$target_dir/release/verify-$name"
