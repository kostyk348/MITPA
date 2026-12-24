#!/usr/bin/env bash
# install.sh -- fetch MITPA-1.2 and put LICENSE + NOTICE into the current repository.
#
# One line (no clone, no manual cutting):
#
#   curl -fsSL https://raw.githubusercontent.com/kostyk348/MITPA/master/install.sh | bash -s -- "2026 Your Name"
#
# Options:
#   bash install.sh "Your Name" [target-dir]        year = current year
#   bash install.sh "2026 Your Name" [target-dir]   explicit year
#   bash install.sh --force "2026 Your Name" [...]  overwrite an existing LICENSE
#
# Downloads the canonical LICENSE from GitHub (override the URL with MITPA_URL=... for a
# mirror or a local file URL), fills the copyright line, writes LICENSE and NOTICE.
# Refuses to overwrite an existing LICENSE without --force.
set -euo pipefail

RAW_URL="${MITPA_URL:-https://raw.githubusercontent.com/kostyk348/MITPA/master/LICENSE}"

FORCE=0
if [ "${1:-}" = "--force" ]; then FORCE=1; shift; fi
ARG="${1:-}"
DEST="${2:-.}"
if [ -z "$ARG" ]; then
  echo "usage: ... | bash -s -- \"[YEAR] Your Name\" [target-dir]" >&2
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
if [ -z "$NAME" ]; then echo "install.sh: no name given" >&2; exit 2; fi
if [ ! -d "$DEST" ]; then echo "install.sh: target directory '$DEST' does not exist" >&2; exit 1; fi
if [ -e "$DEST/LICENSE" ] && [ "$FORCE" -ne 1 ]; then
  echo "install.sh: $DEST/LICENSE already exists; not overwriting (use --force)" >&2
  exit 1
fi

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$RAW_URL" > "$tmp"
elif command -v wget >/dev/null 2>&1; then
  wget -qO- "$RAW_URL" > "$tmp"
else
  echo "install.sh: need curl or wget to download the licence" >&2
  exit 1
fi
if ! grep -q 'MITPA-1.2' "$tmp"; then
  echo "install.sh: downloaded text does not look like MITPA-1.2 ($RAW_URL)" >&2
  exit 1
fi

# awk, not sed: the name may contain '&' or '/' and sed would interpret both.
# & is special in a gsub replacement: split the name on it and join with \&.
awk -v name="$NAME" -v year="$YEAR" '
  BEGIN {
    n = split(name, part, "&")
    esc = part[1]
    for (k = 2; k <= n; k++) esc = esc "\\&" part[k]
    name = esc
  }
  { gsub(/<COPYRIGHT HOLDER>/, name); gsub(/<YEAR>/, year); print }
' "$tmp" > "$tmp.lic"

if grep -qE '<COPYRIGHT HOLDER>|<YEAR>' "$tmp.lic"; then
  echo "install.sh: substitution failed; refusing to install an unmodified LICENSE" >&2
  rm -f "$tmp.lic"
  exit 1
fi
mv "$tmp.lic" "$DEST/LICENSE"
chmod 644 "$DEST/LICENSE"

cat > "$DEST/NOTICE" <<EOF
This work is licensed under the MIT + Persons, Academics, AI Services and Agents License (MITPA-1.2).
SPDX-License-Identifier: LicenseRef-MITPA-1.2
Copyright (c) $YEAR $NAME
The licence text is in LICENSE. The canonical copy of the licence is at
https://github.com/kostyk348/MITPA
EOF

echo "wrote $DEST/LICENSE and $DEST/NOTICE"
echo "copyright line: Copyright (c) $YEAR $NAME"
echo "SPDX identifier for package metadata: LicenseRef-MITPA-1.2"
