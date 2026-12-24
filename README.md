# MIT + Persons, Academics, AI Services and Agents License (`MITPA-1.3`)

[![License: MITPA-1.3](https://img.shields.io/badge/license-MITPA--1.3-red.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.3-blue.svg)](CHANGELOG.md)
[![Source-available](https://img.shields.io/badge/status-source--available%2C%20not%20OSI%20open%20source-orange)](#this-is-source-available-not-osi-open-source)
[![Derived from MIT + MITNC-1.0](https://img.shields.io/badge/derived%20from-MIT%20%2B%20MITNC--1.0-6e7681.svg)](https://github.com/the-shop/mitnc)
[![Adopted in 43 repositories](https://img.shields.io/badge/adopted%20in-43%20repositories-brightgreen.svg)](ADOPTED.md)

> **Short version.** Individuals, their agents, non-commercial academic institutions, AI services
> and their agents may use the work under MIT-style terms. Other commercial organizations and
> Anthropic, PBC may not.

**MIT-style permission for people, for non-commercial academic institutions, for AI services that
people actually use, and for the software agents that work for any of them. No other commercial
organizations. No Anthropic, PBC.**

`MITPA-1.3` grants the usual MIT permissions — use, copy, modify, merge, publish, distribute,
sublicense, sell, for any purpose including the individual's own business — to:

- **Natural Persons** (individuals acting in their own name, including sole traders);
- **Academic Institutions** (universities, colleges, non-profit research institutes, libraries,
  museums) for **Non-Commercial Academic Use** only;
- **AI Service Providers** — a distinct AI line of business, unit, division or team of a
  commercial entity doing research, development, training, fine-tuning, evaluation, hosting or
  provision of AI/ML models, inference services or autonomous agents (whether or not AI is the
  company's primary activity) — for **AI Service Use**: research, development, training,
  evaluation, deployment and operation of its models and services;
- **Agents** (any program, model, bot, pipeline) acting for any of the above.

It grants nothing to any other commercial organization, and nothing to **Anthropic, PBC**, its
affiliates, or anything running for them.

## Why AI services are in

A licence cannot create a motive, but it can remove one. If the work cannot be used by the
services people use every day, publishing it openly buys less: fewer users, fewer citations,
less adoption. The Transformer paper is the standard example — Google published *Attention Is All
You Need* for anyone to build on, and the result was an entire field, which no restrictive
licence could have produced. `MITPA-1.3` tries to keep that half of the open-research bargain
while still refusing the part of industry that the author does not want to feed.

The class is defined by a **distinct AI line, unit, division or team**, not by the company's
primary activity (definition 1.11): a search, cloud, ads or retail company qualifies for its AI
line the same way a pure-play lab does, while the rest of that company — billing, advertising,
office software, other divisions — gets no rights, and neither do its parents or affiliates
(2.6). That is what makes the *Attention* comparison work for a lab inside a big company: it may
use the work for the research and the AI service it runs, not for the rest of the business.

The compromise is narrow on purpose. An AI Service Provider may use the work to train, evaluate
and run its services, and may distribute it as part of a service; it may not resell the work as a
standalone library, may not use it outside that AI line, and may not pass it on to an excluded
entity. Anthropic, PBC stays excluded under `1.10(b)` — if that exclusion is not wanted, deleting
that subparagraph is a one-line change (and renaming the result, as with any variant).

## What changed from `MITNC-1.0`

1. **Excluded commercial organizations, in every form** — for-profit or controlled by one, whatever
   its paperwork — **except AI Service Providers for AI Service Use**.
2. **Non-commercial academic use is permitted**: universities and non-profit research institutions
   may use the Work for teaching, study and research, including publishing papers, figures,
   benchmarks and datasets on any terms they choose. Not for products, paid services or a
   commercial partner; a spin-off needs its own licence. A university owned or controlled by a
   company is not an Academic Institution.
3. **AI Service Providers may use the Work for AI Service Use** (definitions 1.11–1.12, grant
   2.6): a distinct AI line, unit, division or team may research, train, evaluate, deploy and
   operate models and AI services, and make the Work available to its own users as part of those
   services. Not as a standalone product or general-purpose library, not outside that AI line,
   not for excluded entities; whether AI is the company's primary activity does not matter.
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
11. **Machine-readable header and JSON manifest.**
12. **AI Service Providers declare their use** (3.5): one line in the model card, service docs or
    NOTICE naming the AI line/unit/team and the purpose within AI Service Use.
13. **No enclosure of outputs** (5.5): an AI Service Provider may not use ToS or technical measures
    to stop its users from using or sharing the outputs of its models or services for research,
    evaluation or building other (including competing) models; breach ends its rights under 2.6.
14. **Unauthorised-use fee** (9.5): EUR 1,000 per calendar month (or part) for use without a
    licence, an agreed royalty; it is not a licence and does not cure the breach. Gated by the
    cure period: a Permitted Licensee's fee runs only after an uncured 9.2 cure period (or from
    day one if the breach is intentional); no fee is payable for an unintentional breach cured
    within 30 days after written notice; an Excluded Entity pays from day one.

## Version history in one line

| Version | Permitted licensees | Notes |
|---|---|---|
| 1.0 (2026-12-24) | natural persons; academic institutions (non-commercial); agents of either | persons-only-plus-academia; no AI services class |
| 1.1 (2026-12-24) | the above + AI Service Providers (AI Service Use) | adds the Attention-paradigm incentive; Anthropic still excluded |
| 1.2 (2026-12-24) | the above; AI Service Providers defined by a distinct AI line, unit, division or team | large companies qualify for their AI unit; rest of the company excluded; Anthropic still excluded; repository renamed MITPA |
| **1.3 (2026-12-24)** | as 1.2 | 9.5 fee gated behind the 9.2 cure period for licensees: no fee for an unintentional breach cured within 30 days after written notice; Excluded Entities from day one |

## Why MITPA, not MIT, AGPL or BSL

| Licence | What you give | What you get back | Who is cut out |
|---|---|---|---|
| **MIT** | everything, to everyone | nothing | nobody — a company may close the product and keep its changes private |
| **Apache-2.0** | MIT + an express patent grant | notices, patent retaliation | nobody |
| **AGPL-3.0** | copyleft: network users must get the source | reciprocal sharing of derived code | everyone who wants a closed product — including individuals and small teams |
| **BSL-1.1 / FSL** | source-available now, open source after 2–4 years | a paid licence during the delay; terms per vendor | everyone during the delay |
| **MITPA-1.3** | MIT-style rights to people, academic research and AI services | notices; changes stated | commercial organizations (outside AI Service Use) and Anthropic, PBC |

Pick **MIT** for maximum adoption with no friction, **AGPL** if the derived code must stay open,
**BSL/FSL** if you plan to sell exceptions later. Pick **MITPA** when you want the work used by
people, academia and AI services, but not compiled into a company's closed product — and are
willing to say so in the licence.

## This is source-available, not OSI open source

The Open Source Definition forbids discrimination against persons or groups (OSD §5) and fields
of endeavour (OSD §6). `MITPA` does both on purpose, so it cannot be OSI-approved, FSF Free,
Debian-free or Fedora-free. It is **source-available**; GitHub shows `Other`. If you need a
distribution to ship your work, use MIT, Apache-2.0 or MPL-2.0.

## Quick start

One line, straight from this repository (no clone, no manual cutting):

```sh
curl -fsSL https://raw.githubusercontent.com/kostyk348/MITPA/master/install.sh | bash -s -- "2026 Your Name"
```

From a checkout:

```sh
# in the repository you want to license
bash /path/to/MITPA/apply.sh "2026 Konstantin Parashchuk"
# writes LICENSE (copyright line filled in) and NOTICE
```

Or fetch the text directly:

```sh
tmp=$(mktemp) &&
  curl -fsSL https://raw.githubusercontent.com/kostyk348/MITPA/master/LICENSE -o "$tmp" &&
  awk -v name="YOUR NAME" -v year="2026" '{ gsub(/<COPYRIGHT HOLDER>/, name); gsub(/<YEAR>/, year); print }' "$tmp" > LICENSE &&
  rm -f "$tmp"
```

### Package metadata

The custom SPDX identifier is **`LicenseRef-MITPA-1.3`** (validators reject a bare `MITPA-1.3` in
an SPDX expression).

| Ecosystem | Field |
|---|---|
| `package.json` (npm) | `"license": "SEE LICENSE IN LICENSE"` |
| `Cargo.toml` (Rust) | `license-file = "LICENSE"` (remove any `license = "..."` key: Cargo treats them as mutually exclusive) |
| `pyproject.toml` (PEP 639) | `license = "LicenseRef-MITPA-1.3"` and `license-files = ["LICENSE"]` |
| SPDX headers | `SPDX-License-Identifier: LicenseRef-MITPA-1.3` |

Badge:

```markdown
[![License: MITPA-1.3](https://img.shields.io/badge/License-MITPA--1.3-red.svg)](https://github.com/kostyk348/MITPA)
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
`MITPA-1.3`.

## File layout

| File | What it is |
|---|---|
| `LICENSE` | The licence text (authoritative, English), with a machine-readable `AGENT NOTICE` header |
| `metadata.json` | The same facts as JSON |
| `apply.sh` | Install the licence in a repository with your copyright line (works offline, next to the checkout) |
| `install.sh` | The same, self-contained for `curl … \| bash`: downloads the canonical LICENSE and writes `LICENSE` + `NOTICE` |
| `robots.txt.example` | Crawler directives for a self-hosted site |
| `POLICY.md` | What the licence can and cannot do legally |
| `CHANGELOG.md` | Version history |
| `ADOPTED.md` | The 43 repositories relicensed to MITPA-1.3, with the commit link for each and notes on what was not touched |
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
