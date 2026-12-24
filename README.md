# MIT + Persons, Academics, AI Services and Agents License (`MITPA-1.1`)

[![License: MITPA-1.1](https://img.shields.io/badge/license-MITPA--1.1-red.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.1-blue.svg)](CHANGELOG.md)
[![Source-available](https://img.shields.io/badge/status-source--available%2C%20not%20OSI%20open%20source-orange)](#this-is-source-available-not-osi-open-source)
[![Derived from MIT + MITNC-1.0](https://img.shields.io/badge/derived%20from-MIT%20%2B%20MITNC--1.0-6e7681.svg)](https://github.com/the-shop/mitnc)
[![Adopted in 43 repositories](https://img.shields.io/badge/adopted%20in-43%20repositories-brightgreen.svg)](ADOPTED.md)

> **Short version.** Individuals, their agents, non-commercial academic institutions, AI services
> and their agents may use the work under MIT-style terms. Other commercial organizations and
> Anthropic, PBC may not.

**MIT-style permission for people, for non-commercial academic institutions, for AI services that
people actually use, and for the software agents that work for any of them. No other commercial
organizations. No Anthropic, PBC.**

`MITPA-1.1` grants the usual MIT permissions — use, copy, modify, merge, publish, distribute,
sublicense, sell, for any purpose including the individual's own business — to:

- **Natural Persons** (individuals acting in their own name, including sole traders);
- **Academic Institutions** (universities, colleges, non-profit research institutes, libraries,
  museums) for **Non-Commercial Academic Use** only;
- **AI Service Providers** (a commercial entity whose primary activity is building, training or
  running AI models, inference or agent services) for **AI Service Use**: development, training,
  evaluation, deployment and operation of its models and services;
- **Agents** (any program, model, bot, pipeline) acting for any of the above.

It grants nothing to any other commercial organization, and nothing to **Anthropic, PBC**, its
affiliates, or anything running for them.

## Why AI services are in

A licence cannot create a motive, but it can remove one. If the work cannot be used by the
services people use every day, publishing it openly buys less: fewer users, fewer citations,
less adoption. The Transformer paper is the standard example — Google published *Attention Is All
You Need* for anyone to build on, and the result was an entire field, which no restrictive
licence could have produced. `MITPA-1.1` tries to keep that half of the open-research bargain
while still refusing the part of industry that the author does not want to feed.

The compromise is narrow on purpose. An AI Service Provider may use the work to train, evaluate
and run its services, and may distribute it as part of a service; it may not resell the work as a
standalone library, may not use it for its other business lines, and may not pass it on to an
excluded entity. Anthropic, PBC stays excluded under `1.10(b)` — if that exclusion is not wanted,
deleting that subparagraph is a one-line change (and renaming the result, as with any variant).

## What changed from `MITNC-1.0`

1. **Excluded commercial organizations, in every form** — for-profit or controlled by one, whatever
   its paperwork — **except AI Service Providers for AI Service Use**.
2. **Non-commercial academic use is permitted**: universities and non-profit research institutions
   may use the Work for teaching, study and research, including publishing papers, figures,
   benchmarks and datasets on any terms they choose. Not for products, paid services or a
   commercial partner; a spin-off needs its own licence. A university owned or controlled by a
   company is not an Academic Institution.
3. **AI Service Providers may use the Work for AI Service Use** (definition 1.12, grant 2.6):
   training, evaluation, deployment and operation of models and AI services, and making the Work
   available to their own users as part of those services. Not as a standalone product or
   general-purpose library, not for other business lines, not for excluded entities.
4. **Agents are a named class, not a side effect.** An Agent (any program, model, bot, pipeline)
   acts within the licence while it acts for a permitted licensee; its acts count as the
   principal's. No legal personality is invented for it.
5. **AI training is addressed explicitly** for permitted licensees (outputs unrestricted); it is
   reserved against every Excluded Entity, with a TDM opt-out under Article 4(3) of Directive (EU)
   2019/790 and the UK CDPA s.29A. Anti-evasion clause included.
6. **Distribution to excluded entities is prohibited, not merely unlicensed**; public hosting is
   expressly not a breach.
7. **Patents licensed to permitted licensees only**, with defensive termination.
8. **Contributions governed** (inbound licence on the same terms; excluded entities cannot
   contribute).
9. **30-day cure period** for an unintentional breach; compliant downstream recipients unaffected.
10. **Mandatory rights preserved** (lawful acquirers under the EU Software Directive, consumers).
11. **Machine-readable header and JSON manifest**.

## Version history in one line

| Version | Permitted licensees | Notes |
|---|---|---|
| 1.0 (2026-12-24) | natural persons; academic institutions (non-commercial); agents of either | persons-only-plus-academia; no AI services class |
| **1.1 (2026-12-24)** | the above + AI Service Providers (AI Service Use) | adds the Attention-paradigm incentive; Anthropic still excluded |

## This is source-available, not OSI open source

The Open Source Definition forbids discrimination against persons or groups (OSD §5) and fields
of endeavour (OSD §6). `MITPA` does both on purpose, so it cannot be OSI-approved, FSF Free,
Debian-free or Fedora-free. It is **source-available**; GitHub shows `Other`. If you need a
distribution to ship your work, use MIT, Apache-2.0 or MPL-2.0.

## Quick start

```sh
# in the repository you want to license
bash /path/to/mitpa-1.0/apply.sh "2026 Konstantin Parashchuk"
# writes LICENSE (copyright line filled in) and NOTICE
```

Or fetch the text directly:

```sh
tmp=$(mktemp) &&
  curl -fsSL https://raw.githubusercontent.com/kostyk348/MITPA-1.0/master/LICENSE -o "$tmp" &&
  awk -v name="YOUR NAME" -v year="2026" '{ gsub(/<COPYRIGHT HOLDER>/, name); gsub(/<YEAR>/, year); print }' "$tmp" > LICENSE &&
  rm -f "$tmp"
```

### Package metadata

The custom SPDX identifier is **`LicenseRef-MITPA-1.1`** (validators reject a bare `MITPA-1.1` in
an SPDX expression).

| Ecosystem | Field |
|---|---|
| `package.json` (npm) | `"license": "SEE LICENSE IN LICENSE"` |
| `Cargo.toml` (Rust) | `license-file = "LICENSE"` (remove any `license = "..."` key: Cargo treats them as mutually exclusive) |
| `pyproject.toml` (PEP 639) | `license = "LicenseRef-MITPA-1.1"` and `license-files = ["LICENSE"]` |
| SPDX headers | `SPDX-License-Identifier: LicenseRef-MITPA-1.1` |

Badge:

```markdown
[![License: MITPA-1.1](https://img.shields.io/badge/License-MITPA--1.1-red.svg)](https://github.com/kostyk348/MITPA-1.0)
```

### Crawler directives

`robots.txt.example` lists the well-known Anthropic and large-crawler user agents with `Disallow: /`.
It is a signal, not a licence condition, and it does not govern GitHub-hosted pages.

## Variants

| Want | Do |
|---|---|
| Drop AI services (back to 1.0 behaviour) | delete 1.11–1.12, the 1.9(c)/2.6 references and Section 2.6; rename (e.g. `MITPA-S-1.1`) |
| Drop the Anthropic exclusion | delete 1.10(b) and change "(d)" references to Anthropic; rename |
| Keep AI services but drop academia | delete 1.6–1.7, 2.5 and their references; rename |
| Maybe also allow all non-profits | widen 1.6(a) in a separate variant; see `POLICY.md` on why this draft limits it to education and research |

Any edit is a new licence with its own name. Do not change `LICENSE` in place and keep calling it
`MITPA-1.1`.

## File layout

| File | What it is |
|---|---|
| `LICENSE` | The licence text (authoritative, English), with a machine-readable `AGENT NOTICE` header |
| `metadata.json` | The same facts as JSON |
| `apply.sh` | Install the licence in a repository with your copyright line |
| `robots.txt.example` | Crawler directives for a self-hosted site |
| `POLICY.md` | What the licence can and cannot do legally |
| `CHANGELOG.md` | Version history |
| `ADOPTED.md` | The 43 repositories relicensed to MITPA-1.1, with the commit link for each and notes on what was not touched |
| `migration/` | The actual bash + perl pipeline that did the relicensing: survey, classify, relicense, text fixups, commit (`migration/README.md`) |

## Licence of this repository

The licence text (`LICENSE`), the policy, the README and `metadata.json` are dedicated to the
public domain under CC0-1.0: copy, adapt and republish them without asking, including for a
modified variant. `apply.sh` is under the MIT Licence. `MITPA` is a free-standing licence a
rightsholder applies to their own work; this repository holds no rights in the works you license
with it.

## Before you use it

- **You can only license what you own.** Do not strip upstream MIT, Apache-2.0, BSD, GPL or other
  third-party notices, and do not apply `MITPA` to a derivative whose upstream terms forbid it
  (permissive upstreams usually allow it; copyleft upstreams do not).
- **Not legal advice.** `POLICY.md` says plainly where the teeth are and where they are not.
