#!/usr/bin/env bash
# relicense-commit.sh -- commit and push the MIT -> MITPA-1.1 change in every cloned repo.
# usage: bash relicense-commit.sh /c/tmp/relwork
set -uo pipefail
W="${1:?workdir}"
NAME="Konstantin Parashchuk"
EMAIL="kostyk348@users.noreply.github.com"
MSG=$(cat <<'EOF'
Relicense MIT to MITPA-1.1

The MIT licence in this repository is replaced by the
MIT + Persons, Academics, AI Services and Agents License 1.1 (MITPA-1.1):
SPDX-License-Identifier: LicenseRef-MITPA-1.1, canonical text at
https://github.com/kostyk348/MITPA-1.0

- LICENSE replaced (LICENSE-MIT / LICENSE-APACHE removed where the repo was dual
  MIT OR Apache-2.0); NOTICE added.
- Cargo.toml / package.json / pyproject.toml / plugin.yaml / PKGBUILD licence metadata
  updated to license-file / LicenseRef-MITPA-1.1.
- README badges and current-tense licence statements updated; historical CHANGELOG
  entries left as written.

MITPA-1.1 keeps MIT-style permission for natural persons, non-commercial academic
institutions (non-commercial academic use), AI service providers (AI service use) and
agents acting for them; commercial organizations and Anthropic, PBC are excluded.
EOF
)
ok=0; fail=0
for d in "$W"/*/; do
  repo="$(basename "$d")"
  cd "$d" || continue
  git add -A
  if git diff --cached --quiet; then echo "no-change $repo"; continue; fi
  if git -c user.name="$NAME" -c user.email="$EMAIL" commit -q -m "$MSG" 2>/tmp/commit.err; then
    if git push -q origin HEAD 2>/tmp/push.err; then
      ok=$((ok+1)); echo "pushed    $repo $(git rev-parse --short HEAD)"
    else
      fail=$((fail+1)); echo "PUSH-FAIL $repo: $(head -1 /tmp/push.err)"
    fi
  else
    fail=$((fail+1)); echo "COMMIT-FAIL $repo: $(head -1 /tmp/commit.err)"
  fi
done
echo "pushed=$ok failed=$fail"
