#!/usr/bin/env bash
# bump-version.sh -- move the already relicensed repositories to the current MITPA version.
# usage: bash bump-version.sh WORKDIR [FROM] [TO]      (default: MITPA-1.1 -> MITPA-1.2)
# Re-applies the current LICENSE (holder from the existing copyright line), rewrites the
# FROM version mentions in the repo text files to TO, and commits (no push).
set -uo pipefail
W="${1:?workdir}"
OLD="${2:-MITPA-1.1}"
NEW="${3:-MITPA-1.2}"
OLD_DASH="${OLD/MITPA-/MITPA--}"
NEW_DASH="${NEW/MITPA-/MITPA--}"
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
       --exclude-dir=dist --exclude-dir=vendor -e "$OLD" -e "$OLD_DASH" . 2>/dev/null |
  while IFS= read -r f; do
    OLD="$OLD" NEW="$NEW" OLD_DASH="$OLD_DASH" NEW_DASH="$NEW_DASH" \
      perl -pi -e 's/\Q$ENV{OLD_DASH}\E/$ENV{NEW_DASH}/g; s/\Q$ENV{OLD}\E/$ENV{NEW}/g' "$f"
  done
  git add -A
  if git diff --cached --quiet; then echo "no-change $repo"; continue; fi
  git -c user.name="Konstantin Parashchuk" -c user.email="kostyk348@users.noreply.github.com" \
      commit -q -m "Update licence text $OLD -> $NEW

- LICENSE replaced with $NEW; NOTICE regenerated; README badges and licence mentions
  now say $NEW. Canonical text: https://github.com/kostyk348/MITPA"
  echo "committed $repo"
done
