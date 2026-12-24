#!/usr/bin/env bash
# retry-failed.sh -- re-download the survey rows that failed, one at a time.
set -uo pipefail
CLS="${1:?classified.tsv}"; CACHE="${2:?cache-dir}"
awk -F'\t' '$4=="download-failed"{print $1"\t"$2"\t"$3}' "$CLS" > /tmp/failed-rows.tsv
: > /tmp/retry-result.tsv
while IFS=$'\t' read -r repo path url; do
  f="$CACHE/${repo}__$(printf '%s' "$path" | tr '/' '_')"
  code=$(curl -sSL -w '%{http_code}' "$url" -o /dev/null 2>/dev/null || echo ERR)
  sleep 1
  if curl -fsSL "$url" > "$f" 2>/dev/null; then
    h="$(head -4 "$f" | tr -d '\r' | tr '\n' ' ' | cut -c1-120)"
    printf '%s\t%s\tOK\t%s\n' "$repo" "$path" "$h" >> /tmp/retry-result.tsv
  else
    printf '%s\t%s\tFAIL(code=%s)\t\n' "$repo" "$path" "$code" >> /tmp/retry-result.tsv
  fi
done < /tmp/failed-rows.tsv
cat /tmp/retry-result.tsv
