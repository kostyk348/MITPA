#!/usr/bin/env bash
# clone-all.sh -- shallow-clone every target repository into a work directory.
# usage: bash clone-all.sh targets.tsv workdir
set -uo pipefail
T="${1:?targets.tsv}"; W="${2:?workdir}"
mkdir -p "$W"
ok=0; fail=0
while IFS=$'\t' read -r repo _path; do
  d="$W/$repo"
  if [ -d "$d/.git" ]; then echo "skip  $repo"; continue; fi
  if git clone --depth 1 --single-branch --quiet "https://github.com/kostyk348/$repo.git" "$d" 2>"$W/.err-$repo"; then
    ok=$((ok+1)); echo "ok    $repo ($(git -C "$d" rev-parse --short HEAD))"
  else
    fail=$((fail+1)); echo "FAIL  $repo: $(head -1 "$W/.err-$repo")"
  fi
done < "$T"
echo "cloned ok=$ok fail=$fail"
