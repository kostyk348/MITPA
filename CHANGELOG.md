# Changelog

One version per licence text. Edits after publication become a new version, never an in-place
change of a version that somebody has already applied to a repository.

## 1.3 -- 2026-12-24

Closes a hole in the unauthorised-use fee: a Natural Person or Academic Institution whose breach
is a missed NOTICE (3.1) has 30 days to cure under 9.2, and the fee must not start counting
during those 30 days.

- 9.5 rewritten as (a) and (b): (a) an Excluded Entity, or any other person who never held a
  licence, pays from the first day of unauthorised use; (b) a person who held a licence pays
  only for use after the Section 9.2 cure period has expired without cure, from the first day
  after that expiry — and from the first day of unauthorised use only if the breach was
  intentional or the person had no right to cure.
- 9.5 now says expressly: no fee is payable by a Permitted Licensee whose breach was
  unintentional and who cured it within that cure period.
- No other change to the operative terms; Anthropic, PBC exclusion (1.10(b)) unchanged.
- SPDX: LicenseRef-MITPA-1.3.

## 1.2 -- 2026-12-24

Makes the AI Service Provider class fit large companies with an AI unit and moves the repository
to a version-free name.

- 1.11 "AI Service Provider": the class is now defined by a **distinct AI line of business,
  unit, division or team** (research, development, training, fine-tuning, evaluation, hosting or
  provision of AI/ML models, inference services, autonomous agents), not by whether AI is the
  entity's *primary activity*. A search, cloud, ads or retail company qualifies for its AI line;
  a pure-play AI vendor qualifies as before.
- 1.12 "AI Service Use" and 2.6: the grant is limited to that AI line, unit, division or team
  and to AI Service Use only; the entity's other products, services, divisions, parents and
  affiliates remain outside the licence, and standalone resale stays forbidden.
- Anthropic, PBC exclusion (1.10(b)) is unchanged: the named ban stays in the base licence, not
  in a side variant.
- Repository renamed MITPA-1.0 -> MITPA (canonical URL https://github.com/kostyk348/MITPA;
  GitHub redirects the old URLs). SPDX: LicenseRef-MITPA-1.2.
- Added install.sh (one-line curl installer) and the "why MITPA, not MIT/AGPL/BSL" comparison.
- New 3.5: an AI Service Provider must publish a one-line declaration (model card, service docs
  or NOTICE) naming the AI line, unit or team that uses the Work and the purpose within AI
  Service Use.
- New 5.5: an AI Service Provider may not use terms of service or technical measures to prohibit
  or restrict its users from using, reproducing or sharing outputs of its models or services for
  research, evaluation or developing other (including competing) models or services; breach ends
  its rights under 2.6.
- New 9.5: unauthorised-use fee of EUR 1,000 per calendar month (or part) for use without a
  licence, stated as a reasonable royalty; paying it is not a licence and does not cure.

## 1.1 -- 2026-12-24

Adds the AI Service Provider class, so openly published work can be adopted by the AI services
people actually use (the *Attention Is All You Need* pattern: an open result the whole field can
build on), without opening the licence to industry at large.

- New definitions 1.11 "AI Service Provider" and 1.12 "AI Service Use": a Commercial Entity
  (not Anthropic PBC or an affiliate) whose primary activity is development, training,
  fine-tuning, evaluation, hosting or provision of AI/ML models, inference services or
  autonomous agents to third parties.
- 1.9 "Permitted Licensee" gains (c) AI Service Provider, for AI Service Use only; Agent
  moves to (d) and covers all classes.
- 1.10(a) "Excluded Entity" now carves out AI Service Providers acting within Section 2.6
  from the exclusion of commercial organizations; Anthropic and its affiliates remain excluded
  by 1.10(b).
- New grant 2.6: AI Service Use covers development, training, evaluation, deployment and
  operation of his models and services, including making the Work available to its users as
  part of them. Not permitted: standalone sale or distribution of the Work as a product or
  general-purpose library, use for the provider's other business lines, use by its parent or
  affiliates, passing the Work to excluded entities.
- 2.1 and 5.1 condition the general grant accordingly.
- AGENT NOTICE and SPDX identifier: LicenseRef-MITPA-1.1.
- Version 1.0 text remains in git history (commit bbb2fad); it was the licence without the
  AI Service Provider class.

## 1.0 -- 2026-12-24

First published text.

- Derived from the MIT License and from MITNC-1.0 (MIT + No Claude License by The Shop,
  https://github.com/the-shop/mitnc), which excludes one lab and leaves everyone else, companies
  included, under MIT terms.
- Permitted Licensees: natural persons (including sole traders acting in their own name);
  academic institutions for non-commercial academic use; agents acting for either. Excluded:
  every commercial entity, every other organization that is not an academic institution, and
  Anthropic PBC with its affiliates, staff acting for it and its agents/products/services.
- Non-commercial academic use: teaching, study and research, including publishing research
  outputs on any terms; not products, paid services or work for a commercial partner.
- Agents defined as a class, rights held by the principal, acts attributed to the principal.
- AI training and evaluation permitted for permitted licensees; TDM reserved against excluded
  entities (Article 4(3) Directive (EU) 2019/790; UK CDPA s.29A).
- Distribution to excluded entities prohibited and void; public hosting expressly not a breach;
  sublicences only to permitted licensees on the same terms.
- Patent grant to permitted licensees only; contributions on the same terms; 30-day cure period;
  mandatory rights of lawful acquirers preserved.
- Machine-readable `AGENT NOTICE` header, `metadata.json`, `apply.sh`, `robots.txt.example`,
  `POLICY.md`.
