#!/usr/bin/env bash
# fetch-private.sh -- download licence files of private repositories through gh api
# (their raw download_url carries a token that curl cannot use).
set -uo pipefail
CLS="${1:?classified.tsv}"; CACHE="${2:?cache-dir}"
while IFS=$'\t' read -r repo path url isfork; do
  f="$CACHE/${repo}__$(printf '%s' "$path" | tr '/' '_')"
  [ -s "$f" ] && continue
  if gh api "repos/kostyk348/$repo/contents/$path" --jq .content 2>/dev/null | tr -d '\n\r' | base64 -d > "$f"; then
    echo "ok   $repo ($(wc -c < "$f") bytes)"
  else
    echo "FAIL $repo"; rm -f "$f"
  fi
done < <(awk -F'\t' '$4=="download-failed"{print $1"\t"$2"\t"$3"\t"$4}' "$CLS")
