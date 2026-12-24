#!/usr/bin/env bash
# bump-version.sh -- move the already relicensed repositories from MITPA-1.1 to MITPA-1.2.
# usage: bash bump-version.sh /c/tmp/relwork
# Re-applies the current LICENSE (holder from the existing copyright line), replaces the
# MITPA-1.1 mentions in the repo's text files with MITPA-1.2, and commits.
set -uo pipefail
W="${1:?workdir}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG="$(cd "$HERE/.." && pwd)"

for d in "$W"/*/; do
  repo="$(basename "$d")"
  cd "$d" || continue
  [ -f LICENSE ] || { echo "no LICENSE $repo"; continue; }
  holder="$(grep -m1 '^Copyright (c)' LICENSE | sed 's/^Copyright (c) [0-9]* //')"
  [ -n "$holder" ] || { echo "no holder $repo"; continue; }
  bash "$PKG/apply.sh" --force "2026 $holder" . >/dev/null || { echo "apply FAIL $repo"; continue; }
  grep -rIl --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=target \
       --exclude-dir=dist --exclude-dir=vendor -e 'MITPA-1\.1' -e 'MITPA--1\.1' . 2>/dev/null |
  while IFS= read -r f; do
    perl -pi -e 's/MITPA--1\.1/MITPA--1.2/g; s/MITPA-1\.1/MITPA-1\.2/g' "$f"
  done
  git add -A
  if git diff --cached --quiet; then echo "no-change $repo"; continue; fi
  git -c user.name="Konstantin Parashchuk" -c user.email="kostyk348@users.noreply.github.com" \
      commit -q -m "Update licence text MITPA-1.1 -> MITPA-1.2

- LICENSE replaced with MITPA-1.2 (AI Service Provider defined by a distinct AI line,
  unit, division or team; Anthropic, PBC still excluded; canonical URL now /MITPA).
- NOTICE regenerated; README badges and licence mentions say MITPA-1.2."
  echo "committed $repo"
done
