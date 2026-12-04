#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

name=$(python3 -c 'import tomllib; print(tomllib.load(open("asmr.toml", "rb"))["package"]["name"])')
target_dir=$(cargo metadata --locked --no-deps --format-version 1 |
    python3 -c 'import json,sys; print(json.load(sys.stdin)["target_directory"])')
if [[ "$target_dir" == /var/tmp/project-z-cargo-target ]]; then
    exec 9>"$target_dir/.project-z-cargo-owner.lock"
    flock 9
fi

mkdir -p .work/llvm
raw="$PWD/.work/llvm/$name"
ASMR_EXPORT_STAMP=$(date +%s%N) cargo rustc --locked --release --lib -- \
    -C target-cpu=x86-64 --emit="asm=$raw.s.raw,obj=$raw.o,link"
python3 tools/import_assembly.py "$name" "$raw.s.raw" "src/$name.s"
