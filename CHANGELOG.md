# Changelog

One version per licence text. Edits after publication become a new version, never an in-place
change of a version that somebody has already applied to a repository.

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
