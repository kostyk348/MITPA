#!/usr/bin/env bash
# sizes.sh -- total repo size and default branch for every target repository
set -uo pipefail
T="$1"
while IFS=$'\t' read -r repo _path; do
  gh api "repos/kostyk348/$repo" --jq '"\(.size) KB\t\(.default_branch)\t\(.visibility)\t\(.name)"' 2>/dev/null |
    awk -v r="$repo" '{print $0}' | sed "s/^/${repo}\t/"
done < "$T"
