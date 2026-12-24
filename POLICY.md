# What MITPA-1.3 can and cannot do

The licence is short; the law behind it is not. This page states plainly where the teeth are, where
they are not, and which drafting choices a careful lawyer might question. It is not legal advice;
it is what the draft says and what it assumes.

## What it does

1. **It withholds copyright permission from a class of persons.** Copyright gives an author the
   exclusive right to reproduce, modify, distribute and communicate a work. A licence is a
   conditional permission. A permission granted "to natural persons, academic institutions for
   academic use, AI service providers for AI service use, and agents acting for them" is a
   permission that other commercial organizations do not have — and a company that copies,
   modifies or distributes the work anyway is outside the grant and infringes. This mechanism
   needs no click-through, no registration and no anonymity: it is a limitation on the scope of
   the permission.
2. **It excludes Anthropic explicitly**, with a TDM reservation under Article 4(3) of Directive (EU)
   2019/790 and the UK CDPA s.29A, and grants no patent licence to any excluded entity.
3. **It binds agents through their principals.** Agents have no legal personality. The licence says
   so outright: an agent acts within the licence only for a permitted licensee, and its acts are
   the principal's.
4. **It permits non-commercial academic use** (definition 1.7, grant 2.5) — teaching, study and
   research at a university, college or non-profit research institution, with research outputs
   publishable on any terms.
5. **It permits AI Service Use by AI Service Providers** (definitions 1.11–1.12, grant 2.6): a
   distinct AI line, unit, division or team of a company — whether or not AI is the company's
   primary activity — may research, train, evaluate, deploy and operate models and AI services,
   including making the work available inside those services, but not as a standalone product and
   not outside that AI line.
6. **It carries a patent grant and defensive termination** for permitted licensees.
7. **It carries a cure period** for unintentional breaches and protects compliant downstream
   recipients.
8. **It requires AI Service Providers to declare their use** (3.5) — one line in a model card,
   docs or NOTICE naming the AI line and the purpose; individuals, academia and their agents have
   no such duty beyond the ordinary notices.
9. **It forbids AI Service Providers to enclose outputs** (5.5): no ToS or technical measure may
   stop users from using or sharing outputs for research, evaluation or building other models;
   breach ends the provider's 2.6 rights.
10. **It states an unauthorised-use fee** (9.5): EUR 1,000 per calendar month (or part) for use
    without a licence, as a reasonable royalty — not a licence, not a cure. It is gated by the
    9.2 cure period for anyone who held a licence: no fee for an unintentional breach cured
    within 30 days after written notice, the fee runs only from the day after an uncured cure
    period (or from day one if the breach is intentional); Excluded Entities and other persons
    who never held a licence pay from the first day.

## What it cannot do

1. **It cannot forbid reading.** Reading, viewing or listening to a publicly accessible work is not
   an act of copying in most legal systems. An employee of an excluded company who reads your
   README is not a licensee and not an infringer. What is controlled is copying, redistribution,
   modification and making available.
2. **It cannot protect ideas or algorithms.** Copyright protects expression, not ideas, procedures,
   methods or mathematical concepts. Anyone may independently implement the idea behind your code.
   Section 2.4 says so on purpose.
3. **It cannot bind people who never form a relationship with it.** A licence binds those who
   exercise rights under it.
4. **It cannot override mandatory exceptions.** In the EU a lawful acquirer of a computer program
   keeps the rights of observation, study and testing and, in defined cases, decompilation
   (Directive 2009/24/EC, Articles 5 and 6), which cannot be waived by contract. Similar limits
   exist elsewhere. Section 10.3 acknowledges this.
5. **It cannot prevent an organization from paying for a separate licence.** That is the point;
   Section 2.2 leaves the excluded entity to negotiate.
6. **It cannot make enforcement cheap.** A licence gives grounds, not a budget.

## The AI-service carve-out: why it is there and what it risks

**Why.** A licence that forbids every company makes an openly published work less useful to the
people it is meant to reach. Open release pays off through adoption; if no product or service may
touch the work, the author gets few users and little credit, and the incentive to publish falls.
The model is the Transformer paper: published openly, built on by everyone, and the field moved.
The carve-out tries to keep that path open without letting the whole of industry in.

**What it risks.**
- *Boundary gaming.* Version 1.2 defines the class by a **distinct AI line of business, unit,
  division or team** (1.11), not by the company's primary activity, so a search, cloud, ads or
  retail company qualifies for its AI unit the way a pure-play lab does. The risk is a company
  dressing a non-AI team as an "AI unit": the answer is 1.11's description of the activity
  (research, development, training, fine-tuning, evaluation, hosting or provision of AI/ML models,
  inference services or autonomous agents), 1.12's limit to AI Service Use, and 2.6's limit of
  the grant to that line, unit, division or team and not to parents, affiliates or other
  business. Expect argument about where the line runs; there is no bright line to hand a court.
- *The service may be a wrapper.* A company that ships the work as a "service" without building
  models is arguably not an AI Service Provider (its activity is not model development or
  inference); the definition is broad enough that "inference services" covers hosting, which is
  the intent.
- *A big company's AI line is only as narrow as its remit.* If the AI unit also builds the
  company's advertising or billing systems, that work is AI Service Use in form only; 1.12
  excludes the entity's business outside the AI line, but facts are facts.
- *It is not a licence to resell.* 1.12 excludes standalone sale of the work or a Derivative; a
  provider that wants to redistribute the code as a library needs a separate licence.
- *Anthropic exclusion is a named-target carve-out.* A court is unlikely to strike down a
  licensee class chosen by the licensor in a private copyright licence, but if a clause were
  held unenforceable, Section 11.1 limits the effect to the minimum the law requires. Do not rely
  on it as a weapon; rely on it as a statement.
- *"AI service" is not "AI training allowed to anyone".* Companies outside the class still get no
  training rights (Section 5.2). A company that trains on the work without being an AI Service
  Provider is outside the licence.

## The 1.2 enforcement additions: what they can and cannot do

- **Declaration (3.5)** is the cheapest of the three: a condition on AI Service Use, not a duty
  on individuals or academia. A missing notice is a breach under Section 9 (curable if
  unintentional). Its value is evidentiary: if a provider does not name the AI line in its model
  card, docs or NOTICE, the author can point to the condition instead of arguing about the scope
  of 1.11. A provider that will not publish one line must not use the Work.
- **No enclosure of outputs (5.5)** is a condition on the 2.6 grant: use the Work inside your
  service, but do not contractually or technically lock the outputs down against users who want
  to research, evaluate or build competing models with them. It is the anti-enclosure rule for
  the original complaint (open base in, closed results out). What it does not do: it does not
  reach a provider that never invokes 2.6, and for users who are not parties to the licence the
  lever is the provider's breach of condition, not a direct claim by the user.
- **Unauthorised-use fee (9.5)** is framed as an agreed royalty for use without a licence,
  **not** as an automatic licence and **not** as a penalty. Copyright law already gives damages;
  9.5 puts a number on the floor (EUR 1,000 per month) so a rights holder has something concrete
  to claim. Version 1.3 gates it behind the 9.2 cure period for anyone who held a licence: a
  Natural Person or university whose breach is an unintentional missed NOTICE and who cures it
  within 30 days after written notice owes nothing, and the fee for such a licensee starts
  only the day after the uncured cure period; an Excluded Entity, never licensed, owes from
  day one. Risky parts: in common-law courts a sum that is really a penalty is unenforceable
  (liquidated damages must be a genuine estimate of loss); in the EU a fees-on-breach clause may
  be reviewed for unfairness; and the fee cannot bind an excluded entity that never accepted the
  licence. 9.5 therefore operates only "to the extent applicable law permits"; if a court strikes
  it down, the rest of the licence stands (11.1) and ordinary copyright remedies remain.
- **EUR 1,000 is a number, not a market price.** It is low enough to be defensible and high
  enough that a compliance officer asks a question; it is not a business model. Change it only
  by a new version of the licence.

## Choices in the draft a reader might question

- **Commercial, not "for-profit".** The exclusion targets organizations that sell goods or
  services (or are controlled by one), not every organization with a surplus. A municipal library,
  a public museum, a university hospital on a non-profit footing are in, unless controlled by a
  commercial entity or working primarily for one.
- **A sole trader is a natural person; an employee is not.** An individual acting in their own
  name is in; the same individual acting for a company is acting for an Organization.
- **Research outputs are explicitly free.** Otherwise the academic permission would be
  meaningless. Section 2.5 limits only the Work and its Derivatives.
- **Using an excluded lab's hosted model is the grey zone.** Definition 1.10(d) excludes agents
  operated for the benefit of an excluded entity. A person who sends the work through a hosted
  model of an excluded lab is plausibly outside the licence for that act. If that matters to you,
  run models you control locally.
- **TDM reservation must be machine-readable to be effective in the EU.** A licence text on a
  public repository is weak evidence of an opt-out for web crawling; `robots.txt` on your own host
  is the recognised form. GitHub-hosted pages are not governed by your robots.txt.
- **Public hosting is expressly not a breach.** Section 3.2 says so.
- **No governing-law clause.** Like MIT, the text does not select a forum.

## What it is not

- Not an OSI-approved open source licence (OSD §5 and §6).
- Not FSF Free Software, not Debian-main, not Fedora-acceptable.
- Not a politically neutral instrument: it is a position about who should get public work.
- Not legal advice.
