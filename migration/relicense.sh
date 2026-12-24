#!/usr/bin/env bash
# relicense.sh -- replace the MIT licence of kostyk348's own repositories with MITPA-1.1.
#
# usage: bash relicense.sh /c/tmp/relwork
# Requires the clones of the target repositories and the MITPA-1.1 package next to this script
# (../LICENSE, ../apply.sh). Does NOT commit or push: relicense-commit.sh does that after review.
set -uo pipefail

W="${1:?workdir with clones}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG="$(cd "$HERE/.." && pwd)"
YEAR=2026

is_contrib() {  # the old copyright line named contributors / authors / a team
  local line
  line="$(grep -m1 -i '^Copyright' "$1")"
  case "$line" in
    *ontributor*|*uthor*|*Team*|*team*) return 0 ;;
    *) return 1 ;;
  esac
}

for d in "$W"/*/; do
  repo="$(basename "$d")"
  cd "$d" || continue
  git diff --quiet 2>/dev/null || { echo "dirty, skip  $repo"; continue; }

  # ---- old licence text looked at before overwrite
  old=""
  for cand in LICENSE LICENSE-MIT; do [ -f "$cand" ] && old="$cand" && break; done
  [ -n "$old" ] || { echo "NO-LICENSE   $repo"; continue; }
  if grep -q 'MITPA-1' "$old"; then echo "already      $repo"; continue; fi
  if grep -qiE 'Apache License' "$old"; then echo "NOT-MIT      $repo"; continue; fi

  # ---- holder name for the new copyright line
  if is_contrib "$old"; then HOLDER="Konstantin Parashchuk and contributors"; else HOLDER="Konstantin Parashchuk"; fi

  # ---- drop old MIT / Apache licence files (only at the repository root)
  rm -f LICENSE LICENSE-MIT LICENSE-APACHE
  if ! bash "$PKG/apply.sh" --force "$YEAR $HOLDER" . >/dev/null; then
    echo "APPLY-FAIL   $repo"; continue
  fi

  # ---- Cargo.toml: license = "MIT..." -> license-file = "<rel>/LICENSE"; workspace inheritance
  find . -name Cargo.toml -not -path './.git/*' -not -path '*/vendor/*' -not -path '*/target/*' -not -path '*/node_modules/*' 2>/dev/null |
  while IFS= read -r f; do
    dir="$(dirname "$f")"
    rel="LICENSE"
    if [ "$dir" != "." ]; then
      depth="$(printf '%s' "${dir#./}" | awk -F/ '{print NF}')"
      rel="$(printf '../%.0s' $(seq 1 "$depth"))LICENSE"
    fi
    perl -pi -e 's/^license = "MIT(?: OR Apache-2\.0)?"$/license-file = "'"$rel"'"/; s/^license\.workspace = true$/license-file.workspace = true/' "$f"
  done

  # ---- package.json: "license": "MIT" -> "SEE LICENSE IN <rel>"
  find . -name package.json -not -path './.git/*' -not -path '*/node_modules/*' -not -path '*/target/*' 2>/dev/null |
  while IFS= read -r f; do
    dir="$(dirname "$f")"
    rel="LICENSE"
    if [ "$dir" != "." ]; then
      depth="$(printf '%s' "${dir#./}" | awk -F/ '{print NF}')"
      rel="$(printf '../%.0s' $(seq 1 "$depth"))LICENSE"
    fi
    perl -pi -e 's/"license": "MIT"/"license": "SEE LICENSE IN '"$rel"'"/' "$f"
  done

  # ---- pyproject.toml: PEP 621 licence field and the MIT classifier
  find . -name pyproject.toml -not -path './.git/*' -not -path '*/node_modules/*' -not -path '*/target/*' 2>/dev/null |
  while IFS= read -r f; do
    perl -pi -e 's/^license = \{ ?text = "MIT" ?\}$/license = { text = "MITPA-1.1 (LicenseRef-MITPA-1.1)" }/; s/^\s*"License :: OSI Approved :: MIT License",\s*$//' "$f"
  done

  # ---- plugin.yaml (Hermes plugin manifest)
  [ -f plugin.yaml ] && perl -pi -e 's/^license: MIT$/license: LicenseRef-MITPA-1.1/' plugin.yaml

  # ---- README / docs / site text
  files="$(find . -type f \
        \( -name 'README*.md' -o -name '*.html' -o -name '*.htm' \) \
        -not -path './.git/*' -not -path '*/node_modules/*' -not -path '*/target/*' \
        -not -path '*/vendor/*' -not -path './sint-os/skills/*' \
        -not -path '*/dist/*' -not -path '*/site/*' -not -name 'CREDITS.md' 2>/dev/null)"
  # site/*.html is excluded above (it embeds data); handle explicit site pages separately
  for s in site/index.html site/en.html; do [ -f "$s" ] && files="$files"$'\n'"$s"; done
  [ -n "$files" ] && printf '%s\n' "$files" | while IFS= read -r f; do [ -f "$f" ] && printf '%s\0' "$f"; done | xargs -0 -r perl "$HERE/fix_text.pl"

  echo "done         $repo  holder=$HOLDER"
done
