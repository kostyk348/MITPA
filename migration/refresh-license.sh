#!/usr/bin/env bash
# refresh-license.sh -- after editing the LICENSE text of the current version, regenerate
# LICENSE + NOTICE in the clones and fold the change into the unpushed 1.2 commit.
# usage: bash refresh-license.sh /c/tmp/relwork
set -uo pipefail
W="${1:?workdir}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG="$(cd "$HERE/.." && pwd)"
for d in "$W"/*/; do
  repo="$(basename "$d")"
  cd "$d" || continue
  holder="$(grep -m1 '^Copyright (c)' LICENSE | sed 's/^Copyright (c) [0-9]* //')"
  [ -n "$holder" ] || { echo "no holder $repo"; continue; }
  bash "$PKG/apply.sh" --force "2026 $holder" . >/dev/null || { echo "apply FAIL $repo"; continue; }
  git add -A
  if git diff --cached --quiet; then echo "unchanged $repo"; continue; fi
  if git log -1 --pretty=%s | grep -q '^Update licence text MITPA-1.1 -> MITPA-1.2'; then
    git -c user.name="Konstantin Parashchuk" -c user.email="kostyk348@users.noreply.github.com" \
        commit -q --amend --no-edit
  else
    git -c user.name="Konstantin Parashchuk" -c user.email="kostyk348@users.noreply.github.com" \
        commit -q -m "Refresh MITPA-1.2 LICENSE text (declaration 3.5, no-enclosure 5.5, fee 9.5)"
  fi
  echo "refreshed $repo"
done
