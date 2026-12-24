#!/usr/bin/env bash
# survey.sh -- list every LICENSE/COPYING/NOTICE-like file in kostyk348's own repositories.
# Output TSV: repo <TAB> path <TAB> download_url   (forks are listed but marked with X in col 4)
set -uo pipefail
OWNER=kostyk348
OUT="${1:-$TMPDIR/lic-survey.tsv}"
: > "$OUT"
gh repo list "$OWNER" --limit 300 --json name,isFork \
  --jq '.[] | .name + "\t" + (.isFork|tostring)' |
while IFS=$'\t' read -r repo isfork; do
  gh api "repos/$OWNER/$repo/contents" --paginate \
    --jq '.[] | select(.type=="file") | select(.name|test("^(LICENSE|COPYING|UNLICENSE|NOTICE)")) | .path + "\t" + (.download_url // "")' 2>/dev/null |
  while IFS=$'\t' read -r path url; do
    printf '%s\t%s\t%s\t%s\n' "$repo" "$path" "$url" "$isfork" >> "$OUT"
  done
done
echo "rows: $(wc -l < "$OUT")"
