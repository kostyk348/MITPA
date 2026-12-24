#!/usr/bin/env bash
# heads.sh -- print leading lines of cached licence files for selected classes
set -uo pipefail
CLS="${1:?classified.tsv}"; CACHE="${2:?cache-dir}"
while IFS=$'\t' read -r repo path isfork cls holder; do
  case "$cls" in mit-own|mit-other|other) ;; *) continue ;; esac
  f="$CACHE/${repo}__$(printf '%s' "$path" | tr '/' '_')"
  [ -f "$f" ] || continue
  echo "--- $repo | $path | $cls | fork=$isfork"
  head -5 "$f" | tr -d '\r' | sed 's/^/    /'
done < "$CLS"
