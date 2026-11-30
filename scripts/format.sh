#!/usr/bin/env bash
# Formats this project's own sources, or checks them with --check.
#
# external/ is a pinned Steam Audio submodule and is never touched; git does
# not descend into it, and the grep is there for the day it is not a submodule.
#
# The clang-format version is pinned in .github/workflows/ci.yml and in the
# README; run the same one locally or the check will disagree about braces.
set -euo pipefail
cd "$(dirname "$0")/.."

files=()
while IFS= read -r file; do
    files+=("$file")
done < <(git ls-files '*.cpp' '*.h' '*.mm' '*.comp' | grep -v '^external/')

if [ "${1:-}" = "--check" ]; then
    exec clang-format --dry-run --Werror "${files[@]}"
fi
exec clang-format -i "${files[@]}"
