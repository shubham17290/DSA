#!/usr/bin/env bash
# Syntax-check every .cpp file in the repository with g++ -std=c++17.
# Exclusions: none. The Windows-only calculator dashboard compiles to a
# portable stub on non-Windows platforms (see its #ifdef _WIN32 guard),
# so it is checked like every other file.
set -u
cd "$(dirname "$0")/.." || exit 1

failures="$(mktemp)"
trap 'rm -f "$failures"' EXIT

# Parallel syntax check; record failing files instead of stopping early.
find . -path './.git' -prune -o -type f -name '*.cpp' -print0 |
  xargs -0 -P "$(nproc 2>/dev/null || echo 4)" -I{} sh -c '
    if ! g++ -std=c++17 -fsyntax-only -w "$1" 2>/dev/null; then
      echo "$1" >> "$2"
      echo "FAIL: $1"
      g++ -std=c++17 -fsyntax-only -w "$1" 2>&1 | head -5
    fi
  ' _ {} "$failures"

total="$(find . -path './.git' -prune -o -type f -name '*.cpp' -print | wc -l)"
failed="$(wc -l < "$failures")"
echo "Compile check: $((total - failed))/$total files passed, $failed failed."
[ "$failed" -eq 0 ]
