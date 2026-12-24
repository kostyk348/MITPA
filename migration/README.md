# Replacing MIT with MITPA-1.1 across repositories

These scripts are the actual pipeline used on 2026-12-24 to relicense 43 repositories of
`kostyk348` from MIT to MITPA-1.1. They are kept as provenance and can be re-run for a new
batch (a later version, or newly created repositories). They are bash + perl on purpose:
no new Python tooling is introduced.

## Steps

| Script | What it does |
|---|---|
| `survey.sh` | lists every `LICENSE*`/`COPYING*`/`NOTICE*` at the root of every repo (forks marked) |
| `classify.sh` | downloads each file and classifies it: `mit-own`, `mit-other`, `apache`, `other`; a licence counts as own when MIT text names the author |
| `fetch-private.sh` | fetches the licence files of private repositories through `gh api` (their `download_url` tokens do not work with curl) |
| `clone-all.sh` | shallow-clones the target repositories into a work directory |
| `scan-mit.sh` | finds remaining MIT references in the clones (README, docs, manifests) |
| `relicense.sh` | per repo: chooses holder, replaces `LICENSE` with MITPA-1.1 via `apply.sh --force`, writes `NOTICE`, rewrites manifests and runs `fix_text.pl` on README/docs/site pages |
| `fix_text.pl` | rewrites badge URLs and current-tense licence statements; skips third-party mentions (Tabler, Wayland, SIL OFL, mistral.rs, bundled skills) |
| `fix-manifests.sh` | idempotent manifest pass: Cargo `license = "MIT"` -> `license-file = "…/LICENSE"` (CRLF-aware), `license.workspace = true` -> `license-file.workspace = true`, npm `"SEE LICENSE IN …"`, PEP 621 text + classifier removal, `plugin.yaml` |
| `fixups.pl`, `fixups2.pl` | hand-written literal replacements for the repos the generic rules cannot cover (dual-licence blocks in `nosi-news`, comparison tables in `CapsuleCraft`, site footers, "do whatever you want" promises that no longer match the licence, ...) |
| `relicense-commit.sh` | commits and pushes every clone with one message |
| `sizes.sh`, `heads.sh`, `retry-failed.sh` | helpers used while surveying |

Second pass, same day (MITPA-1.1 -> 1.2):

| Script | What it does |
|---|---|
| `bump-version.sh` | re-applies the new LICENSE to every clone, rewrites the FROM version (`MITPA-1.1`) mentions to TO (`MITPA-1.2`), commits |
| `refresh-license.sh` | after a further edit of the LICENSE text, regenerates `LICENSE` + `NOTICE` and amends the unpushed 1.2 commit |

Third pass, same day (1.2 -> 1.3): the same script with explicit versions —
`bash bump-version.sh /c/tmp/relwork MITPA-1.2 MITPA-1.3` — after 1.3 gated the 9.5 fee
behind the 9.2 cure period.

## Rules the pass followed

1. **Only the author's own MIT licences.** Forks (`isFork`), AGPL/GPL/CC0/proprietary licences and
   third-party files inside the repos keep their terms.
2. **Third-party statements stay.** Mentions of Tabler icons (MIT), the Wayland protocol (MIT),
   SIL OFL fonts, `mistral.rs`, the bundled `sint-os/skills/*` (z-ai), `vendor/latex-rust`,
   Cargo/npm lock files and CHANGELOG history were left untouched.
3. **Dual MIT OR Apache-2.0 becomes MITPA-1.1 only** (`mbrs`, `nosi-news`, `plumber`): the Apache
   alternative would let commercial organizations bypass the exclusion, so `LICENSE-APACHE` and
   `LICENSE-MIT` were removed. This is stated in `../ADOPTED.md`.
4. **Archived repositories** (`mbrs`, `sint-devflow-mcp`) were unarchived through the API for the
   commit and re-archived immediately after.
5. **Workflow files were not edited** in `CapsuleCraft` and `nosi-news`: the token has no
   `workflow` scope. Those two `.github/workflows/release.yml` files still write `MIT` into release
   metadata and need a follow-up (`gh auth refresh -h github.com -s workflow`).
6. `funding.json` in `CapsuleCraft` and `mbscada-rs` was left alone: the funding schema expects
   SPDX identifiers; decide manually what to put there.
