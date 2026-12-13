#!/bin/bash
set -o errexit -o nounset -o pipefail
command -v shellcheck >/dev/null && shellcheck "$0"

if [[ $# -eq 0 ]]; then
  files=(internal/api/libwasmvm.*.so)
else
  files=("$@")
fi

for file in "${files[@]}"; do
  echo "Required glibc versions in $file:"
  objdump -T "$file" | sed -n 's/.*GLIBC_\([0-9][.0-9]*\).*/\1/p' | sort -V -u
done
