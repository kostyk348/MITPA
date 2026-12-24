#!/usr/bin/env bash
# scan-mit.sh -- find every remaining MIT reference inside the cloned target repos.
# usage: scan-mit.sh workdir > scan.tsv    (repo, file, line no, text)
set -uo pipefail
W="${1:?workdir}"
for d in "$W"/*/; do
  repo="$(basename "$d")"
  [ -d "$d/.git" ] || continue
  grep -RIn --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=target \
       --exclude-dir=dist --exclude-dir=vendor --exclude-dir=.venv \
       -E 'License-MIT|License%3A%20MIT|licence-MIT|license-MIT|MIT License|MIT licence|MIT license|MIT-лиценз|лицензи[яю] MIT|"license"\s*:\s*"MIT"|license\s*=\s*"MIT"|license\s*=\s*\[[^]]*"MIT"|SPDX-License-Identifier:\s*MIT|license:\s*MIT|LICENSE-MIT' \
       "$d" 2>/dev/null | sed "s|^$W/||; s|\t| |g"
done
