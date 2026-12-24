#!/usr/bin/env bash
# fix-manifests.sh -- idempotent pass over Cargo.toml, package.json, pyproject.toml, plugin.yaml
# in every cloned repo: MIT licence metadata -> MITPA-1.1 (license-file / LicenseRef).
set -uo pipefail
W="${1:?workdir}"
for d in "$W"/*/; do
  repo="$(basename "$d")"
  cd "$d" || continue
  find . -name Cargo.toml -not -path './.git/*' -not -path '*/vendor/*' -not -path '*/target/*' -not -path '*/node_modules/*' 2>/dev/null |
  while IFS= read -r f; do
    dir="$(dirname "$f")"; rel="LICENSE"
    if [ "$dir" != "." ]; then
      depth="$(printf '%s' "${dir#./}" | awk -F/ '{print NF}')"
      rel="$(printf '../%.0s' $(seq 1 "$depth"))LICENSE"
    fi
    perl -pi -e 's{^license = "MIT(?: OR Apache-2\.0)?"(\r?)$}{license-file = "'"$rel"'"$1}; s{^license\.workspace = true(\r?)$}{license-file.workspace = true$1}' "$f"
  done
  find . -name package.json -not -path './.git/*' -not -path '*/node_modules/*' -not -path '*/target/*' 2>/dev/null |
  while IFS= read -r f; do
    dir="$(dirname "$f")"; rel="LICENSE"
    if [ "$dir" != "." ]; then
      depth="$(printf '%s' "${dir#./}" | awk -F/ '{print NF}')"
      rel="$(printf '../%.0s' $(seq 1 "$depth"))LICENSE"
    fi
    perl -pi -e 's{"license": "MIT"}{"license": "SEE LICENSE IN '"$rel"'"}g' "$f"
  done
  find . -name pyproject.toml -not -path './.git/*' -not -path '*/node_modules/*' -not -path '*/target/*' 2>/dev/null |
  while IFS= read -r f; do
    perl -pi -e 's{^license = \{ ?text = "MIT" ?\}(\r?)$}{license = { text = "MITPA-1.1 (LicenseRef-MITPA-1.1)" }$1}; s{^\s*"License :: OSI Approved :: MIT License",\s*$}{}' "$f"
  done
  [ -f plugin.yaml ] && perl -pi -e 's{^license: MIT(\r?)$}{license: LicenseRef-MITPA-1.1$1}' plugin.yaml
  echo "manifests  $repo"
done
