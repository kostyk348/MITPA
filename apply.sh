#!/usr/bin/env bash
# apply.sh -- put MITPA-1.1 into a repository with the copyright line filled in.
#
#   bash apply.sh "Konstantin Parashchuk" [target-dir]          # year = current year
#   bash apply.sh "2026 Konstantin Parashchuk" [target-dir]     # explicit year
#
# Writes LICENSE and NOTICE into target-dir (default: current directory). Refuses to
# overwrite an existing LICENSE: a file that is already there belongs to the repository's
# history, not to this script. Pass --force if you really mean it.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$HERE/LICENSE"

FORCE=0
if [ "${1:-}" = "--force" ]; then FORCE=1; shift; fi

ARG="${1:-}"
DEST="${2:-.}"
if [ -z "$ARG" ]; then
  echo "usage: bash apply.sh \"[YEAR] Your Name\" [target-dir]" >&2
  exit 2
fi

# "2026 Jane Doe" -> YEAR=2026 NAME="Jane Doe"; "Jane Doe" -> YEAR=today, NAME as given.
case "$ARG" in
  [0-9][0-9][0-9][0-9]\ *)
    YEAR="${ARG%% *}"
    NAME="${ARG#* }"
    ;;
  *)
    YEAR="$(date +%Y)"
    NAME="$ARG"
    ;;
esac

if [ -z "$NAME" ]; then
  echo "apply.sh: no name given" >&2
  exit 2
fi
if [ ! -f "$SRC" ]; then
  echo "apply.sh: LICENSE not found next to the script ($SRC)" >&2
  exit 1
fi
if [ ! -d "$DEST" ]; then
  echo "apply.sh: target directory '$DEST' does not exist" >&2
  exit 1
fi
if [ -e "$DEST/LICENSE" ] && [ "$FORCE" -ne 1 ]; then
  echo "apply.sh: $DEST/LICENSE already exists; not overwriting (use --force)" >&2
  exit 1
fi

# awk, not sed: the name may contain '&' or '/' and sed would interpret both.
tmp="$(mktemp)"
awk -v name="$NAME" -v year="$YEAR" '
  BEGIN {
    # & is special in a gsub replacement; escape each literal & by splitting on it.
    n = split(name, part, "&")
    esc = part[1]
    for (k = 2; k <= n; k++) esc = esc "\\&" part[k]
    name = esc
  }
  { gsub(/<COPYRIGHT HOLDER>/, name); gsub(/<YEAR>/, year); print }
' "$SRC" > "$tmp"

if grep -qE '<COPYRIGHT HOLDER>|<YEAR>' "$tmp"; then
  echo "apply.sh: substitution failed; refusing to install an unmodified LICENSE" >&2
  rm -f "$tmp"
  exit 1
fi

mv "$tmp" "$DEST/LICENSE"
chmod 644 "$DEST/LICENSE"

cat > "$DEST/NOTICE" <<EOF
This work is licensed under the MIT + Persons, Academics, AI Services and Agents License (MITPA-1.1).
SPDX-License-Identifier: LicenseRef-MITPA-1.1
Copyright (c) $YEAR $NAME
The licence text is in LICENSE. The canonical copy of the licence is at
https://github.com/kostyk348/MITPA-1.0
EOF

echo "wrote $DEST/LICENSE and $DEST/NOTICE"
echo "copyright line: Copyright (c) $YEAR $NAME"
echo "SPDX identifier for package metadata: LicenseRef-MITPA-1.1"
