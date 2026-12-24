# MIT + Persons, Academics and Agents License (`MITPA-1.0`)

**MIT-style permission for people, for non-commercial academic institutions doing academic work,
and for the software agents that work for either. No commercial organizations. No Anthropic,
PBC.**

`MITPA-1.0` grants the usual MIT permissions — use, copy, modify, merge, publish, distribute,
sublicense, sell, for any purpose including the individual's own business — to:

- **Natural Persons** (individuals acting in their own name, including sole traders);
- **Academic Institutions** (universities, colleges, non-profit research institutes, libraries,
  museums) for **Non-Commercial Academic Use** only;
- **Agents** (any program, model, bot, pipeline) acting for a Natural Person or an Academic
  Institution.

It grants nothing to **Commercial Entities** — for-profit companies in any corporate form, and any
foundation, charity or "research arm" they control — and nothing to **Anthropic, PBC**, its
affiliates, or anything running for them.

It is a derivative of the MIT License and of [`MITNC-1.0`](https://github.com/the-shop/mitnc), the
"MIT + No Claude" licence. `MITNC-1.0` excludes one lab and leaves every company under MIT terms;
`MITPA-1.0` keeps commercial permission out and explicitly permits academic use.

| | May use the Work under `MITPA-1.0` | May not |
|---|---|---|
| Individual human being for themselves (including a sole trader) | yes, any purpose, including paid work | — |
| AI agent, bot or pipeline acting for a natural person | yes, on that person's behalf | — |
| Model an individual trains or runs for themselves | yes (training permitted, outputs unrestricted) | — |
| University, college, non-profit research institute, library, museum | yes, **for teaching, study and non-commercial research only** | commercial products, paid services, work for a commercial partner |
| Company, LLC, partnership, joint venture, cooperative | no | any right |
| Corporate-owned research lab, hospital, foundation, "charity" | no | any right |
| Anthropic, PBC, affiliates, staff acting for it, its models and crawlers | no | any right |

## What changed from `MITNC-1.0`

1. **Commercial organizations are excluded in every form.** `MITNC-1.0` excludes Anthropic and
   leaves all companies under MIT terms. `MITPA-1.0` grants nothing to any Commercial Entity —
   for-profit or controlled by one, whatever its paperwork.
2. **Non-commercial academic work is permitted** (the "academics" in the name): universities and
   non-profit research institutions may use the Work for teaching, study and research, including
   publishing papers, figures, benchmarks and datasets on any terms they choose. They may not use
   it in a product, a paid service, or for a commercial partner's benefit, and a spin-off needs its
   own licence. A university owned or controlled by a company is not an Academic Institution.
3. **Agents are a named class, not a side effect.** An Agent (any program, model, bot, pipeline)
   may act under the licence while it acts for a permitted licensee; its acts count as the
   principal's. No legal personality is invented for it.
4. **AI training is addressed explicitly.** Training, fine-tuning, evaluation and running models is
   permitted to permitted licensees (outputs unrestricted); it is reserved against every Excluded
   Entity, with a TDM opt-out under Article 4(3) of Directive (EU) 2019/790 and the UK CDPA s.29A.
   There is an anti-evasion clause: no routing the Work or model outputs to an excluded entity
   through an agent or a friendly intermediary.
5. **Distribution to excluded entities is prohibited, not merely unlicensed.** Sub-licences are
   valid only to permitted licensees; any grant to an excluded entity is void. Public hosting is
   still expressly not a breach: the restriction is on granting rights, not on the source existing.
6. **Patents are licensed to permitted licensees only**, with defensive termination.
7. **Contributions are governed** (inbound licence on the same terms; excluded entities cannot
   contribute).
8. **A cure period** (30 days after written notice for an unintentional breach) and protection of
   compliant downstream recipients.
9. **Mandatory rights preserved**: nothing purports to override rights a lawful acquirer has under
   mandatory law (e.g. observing, studying and decompiling a program under the EU Software
   Directive) or consumer rights.
10. **Machine-readable header and JSON manifest** so an agent can read who it may work for without
    parsing legal prose.

## If you want the stricter variant (people only)

The academic permission lives in three places in `LICENSE`: definitions 1.5 to 1.7, the references
to them in 1.9(c) and 1.10(a), and Section 2.5. Deleting them yields a "persons and agents only"
licence — but that is a different licence, so rename it (e.g. `MITPA-S-1.0`) rather than editing
this text silently. And before doing that, read the next paragraph.

## Why universities and non-profits are in, and companies are out

An individual researcher is usually at a university; a student is usually at one too. A licence
that says "for individuals" while treating every academic as an organization employee would
forbid most of the people it claims to favour, for the work they most often do. Opening academic
use costs little: universities publish, they do not ship products, and the rare spin-off remains a
commercial entity that needs a licence. The line that keeps this honest is the control test: a
"university" or "institute" that a company owns, funds to act on its behalf, or directs is a
Commercial Entity and gets nothing. See `POLICY.md` for the edge cases.

## This is source-available, not OSI open source

The Open Source Definition forbids discrimination against persons or groups (OSD §5) and fields
of endeavour (OSD §6). `MITPA-1.0` does both on purpose, so it cannot be OSI-approved, FSF Free,
Debian-free or Fedora-free. It is **source-available**; GitHub shows `Other`. If you need a
distribution to ship your work, use MIT, Apache-2.0 or MPL-2.0 instead.

## Quick start

```sh
# in the repository you want to license
bash /path/to/mitpa-1.0/apply.sh "2026 Konstantin Parashchuk"
# writes LICENSE (copyright line filled in) and NOTICE
```

Or fetch the text directly:

```sh
tmp=$(mktemp) &&
  curl -fsSL https://raw.githubusercontent.com/kostyk348/MITPA-1.0/main/LICENSE -o "$tmp" &&
  awk -v name="YOUR NAME" -v year="2026" '{ gsub(/<COPYRIGHT HOLDER>/, name); gsub(/<YEAR>/, year); print }' "$tmp" > LICENSE &&
  rm -f "$tmp"
```

### Package metadata

The custom SPDX identifier is **`LicenseRef-MITPA-1.0`** (validators reject a bare `MITPA-1.0` in
an SPDX expression).

| Ecosystem | Field |
|---|---|
| `package.json` (npm) | `"license": "SEE LICENSE IN LICENSE"` |
| `Cargo.toml` (Rust) | `license-file = "LICENSE"` (remove any `license = "..."` key: Cargo treats them as mutually exclusive) |
| `pyproject.toml` (PEP 639) | `license = "LicenseRef-MITPA-1.0"` and `license-files = ["LICENSE"]` |
| SPDX headers | `SPDX-License-Identifier: LicenseRef-MITPA-1.0` |

Badge:

```markdown
[![License: MITPA-1.0](https://img.shields.io/badge/License-MITPA--1.0-red.svg)](https://github.com/kostyk348/MITPA-1.0)
```

### Crawler directives

`robots.txt.example` lists the well-known Anthropic and large-crawler user agents with `Disallow: /`.
It is a signal, not a licence condition, and it does not govern GitHub-hosted pages.

## File layout

| File | What it is |
|---|---|
| `LICENSE` | The licence text (authoritative, English), with a machine-readable `AGENT NOTICE` header |
| `metadata.json` | The same facts as JSON, readable by an agent or a scanner without parsing prose |
| `apply.sh` | One command to install the licence in a repository with your copyright line |
| `robots.txt.example` | Crawler directives for a self-hosted site |
| `POLICY.md` | What the licence can and cannot do legally; the honest part of the paperwork |
| `CHANGELOG.md` | Version history |

## Before you use it

- **You can only license what you own.** Do not strip upstream MIT, Apache-2.0, BSD, GPL or other
  third-party notices, and do not apply `MITPA-1.0` to a derivative whose upstream terms forbid it
  (permissive upstreams usually allow it; copyleft upstreams do not). Mixed code needs per-file
  notices.
- **Not legal advice.** This is a drafted licence, not a legal opinion, and the authors are not your
  lawyers. `POLICY.md` says plainly where the teeth are and where they are not.

## Licence of this repository

The licence text itself (`LICENSE`), the policy, the README and `metadata.json` are dedicated to
the public domain under CC0-1.0: copy, adapt and republish them without asking, including for a
modified variant. `apply.sh` is under the MIT Licence. `MITPA-1.0` is a free-standing licence a
rightsholder can apply to their own work; it is not a joint work and this repository holds no
rights in the works you license with it.
