#!/usr/bin/env bash
# classify.sh -- download every surveyed licence file and classify it.
# Output TSV: repo <TAB> path <TAB> fork <TAB> class <TAB> copyright line
# class values: mit-own, mit-other, apache, other, empty
set -uo pipefail
IN="${1:?survey.tsv}"
CACHE="${2:-$TMPDIR/lic-cache}"
OUT="${3:-$TMPDIR/lic-classified.tsv}"
mkdir -p "$CACHE"
: > "$OUT"
while IFS=$'\t' read -r repo path url isfork; do
  [ -z "$url" ] && continue
  f="$CACHE/${repo}__$(printf '%s' "$path" | tr '/' '_')"
  # bash redirects stdout, not curl's -o: native curl cannot open MSYS /tmp paths.
  [ -s "$f" ] || curl -fsSL "$url" > "$f" 2>/dev/null || { rm -f "$f"; printf '%s\t%s\t%s\t%s\t%s\n' "$repo" "$path" "$isfork" "download-failed" "" >> "$OUT"; continue; }
  head="$(head -c 4000 "$f")"
  holder="$(grep -ioE 'copyright[^\n]{0,80}' "$f" | head -1 | tr '\t' ' ')"
  if printf '%s' "$head" | grep -qiE 'Permission is hereby granted, free of charge|SPDX-License-Identifier: MIT|^MIT License'; then
    if printf '%s' "$head" | grep -qiE 'kostyk348|Konstantin Parashchuk|Parashchuk'; then cls=mit-own; else cls=mit-other; fi
  elif printf '%s' "$head" | grep -qiE 'Apache License|SPDX-License-Identifier: Apache'; then cls=apache
  elif [ ! -s "$f" ]; then cls=empty
  else cls=other
  fi
  printf '%s\t%s\t%s\t%s\t%s\n' "$repo" "$path" "$isfork" "$cls" "$holder" >> "$OUT"
done < "$IN"
cut -f4 "$OUT" | sort | uniq -c
