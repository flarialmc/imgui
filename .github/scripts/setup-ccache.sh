#!/usr/bin/env bash
set -euo pipefail

ccache_path=$(command -v ccache)
wrapper_dir="$RUNNER_TEMP/imgui-ccache"
mkdir -p "$wrapper_dir"
for compiler in cc c++ gcc g++ clang clang++; do
    ln -s "$ccache_path" "$wrapper_dir/$compiler"
done
printf '%s\n' "$wrapper_dir" >> "$GITHUB_PATH"
