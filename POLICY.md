# What MITPA-1.0 can and cannot do

The licence is short; the law behind it is not. This page states plainly where the teeth are, where
they are not, and which drafting choices a careful lawyer might question. It is not legal advice;
it is what the draft says and what it assumes.

## What it does

1. **It withholds copyright permission from a class of persons.** Copyright gives an author the
   exclusive right to reproduce, modify, distribute and communicate a work. A licence is a
   conditional permission. A permission granted "to natural persons, academic institutions for
   academic use, and agents acting for them" is a permission that commercial organizations do not
   have — and a company that copies, modifies or distributes the work anyway is outside the grant
   and infringes. This mechanism needs no click-through, no registration and no anonymity: it is a
   limitation on the scope of the permission.
2. **It excludes Anthropic explicitly**, with a TDM reservation under Article 4(3) of Directive (EU)
   2019/790 and the UK CDPA s.29A, and grants no patent licence to any excluded entity.
3. **It binds agents through their principals.** Agents have no legal personality. The licence says
   so outright: an agent acts within the licence only for a permitted licensee, and its acts are
   the principal's.
4. **It permits non-commercial academic use** (definition 1.7, grant 2.5) — teaching, study and
   research at a university, college or non-profit research institution, with research outputs
   publishable on any terms.
5. **It carries a patent grant and defensive termination** for permitted licensees.
6. **It carries a cure period** for unintentional breaches and protects compliant downstream
   recipients.

## What it cannot do

1. **It cannot forbid reading.** Reading, viewing or listening to a publicly accessible work is not
   an act of copying in most legal systems, and copyright does not control it. An employee of a
   company who reads your README is not a licensee and not an infringer. What is controlled is
   copying, redistribution, modification and making available — not knowledge, not ideas.
2. **It cannot protect ideas or algorithms.** Copyright protects expression, not ideas, procedures,
   methods or mathematical concepts. Anyone may independently implement the idea behind your code.
   Section 2.4 says so on purpose; pretending otherwise would be a sentence a court ignores.
3. **It cannot bind people who never form a relationship with it.** A licence binds those who
   exercise rights under it. A recipient who receives a copy from a licensee is a licensee under
   Section 3, and an excluded entity so receiving is not. A stranger who copied nothing is outside
   its reach.
4. **It cannot override mandatory exceptions.** In the EU a lawful acquirer of a computer program
   keeps the rights of observation, study and testing and, in defined cases, decompilation
   (Directive 2009/24/EC, Articles 5 and 6), which cannot be waived by contract. Similar limits
   exist elsewhere (for example fair use in the United States). Section 10.3 acknowledges this.
   In practice: an organization that already has a copy may study it; it cannot be stopped from
   knowing what it contains, only from licensing it.
5. **It cannot prevent an organization from paying someone for the work and asking for a separate
   licence.** That is not a loophole; that is the point. Section 2.2 leaves the excluded entity to
   negotiate.
6. **It cannot make enforcement cheap.** A licence is as strong as the willingness and ability to
   enforce it. The licence gives grounds, not a budget.

## Choices in the draft a reader might question

- **Commercial, not "for-profit".** The exclusion is aimed at organizations that sell goods or
  services (or are controlled by one), not at every organization that happens to have a surplus. A
  municipal library, a public museum, a university hospital on a non-profit footing are in, so long
  as they are not controlled by a commercial entity and do not work primarily for one. A
  company-owned "research institute" is out by the control test in 1.5 and 1.6.
- **The control test is deliberate and strict.** "Controlled by or under common control with a
  Commercial Entity", or "conducts its research or teaching primarily for the benefit of a Commercial
  Entity", is the line that stops a company from routing its use through a foundation it funds.
  Expect arguments at the margin about "primarily for the benefit of"; the clause gives a court the
  factors rather than a bright line, which is the honest state of the question.
- **A sole trader is a natural person; an employee is not.** An individual registered as
  self-employed acts as a natural person when acting in their own name. The same individual acting
  for a client company is acting for an Organization and is outside. "On behalf of an Organization"
  is the only workable test an author can apply without auditing payroll.
- **Research outputs are explicitly free.** A university that uses the work in research may
  publish papers, figures, benchmarks and datasets on any terms — otherwise the academic permission
  would be meaningless. A university may also license software it wrote itself freely; Section 2.5
  limits only the Work and its Derivatives.
- **Using an excluded lab's hosted model is the grey zone.** An agent is permitted while it acts
  for a permitted licensee, but definition 1.10(d) excludes agents "operated for the benefit of" an
  excluded entity. A person who sends the work through a hosted model of an excluded lab is
  plausibly outside the licence for that act. If that matters to you, run models you control
  locally.
- **The TDM reservation must be machine-readable to be effective in the EU.** A licence text on a
  public repository is weak evidence of an opt-out for web crawling; `robots.txt` on your own host
  is the recognised form (see `robots.txt.example`). GitHub-hosted pages are not governed by your
  robots.txt.
- **Public hosting is expressly not a breach.** Section 3.2 says publishing openly does not breach
  the licence, and that is honest: the licence withholds rights from excluded entities, it does not
  stop anyone from seeing the source.
- **Patent scope is narrow.** The grant covers only claims owned by the contributor that the work
  as distributed would infringe.
- **No governing-law clause.** Like MIT, the text is a licence of rights under copyright and patent
  law; it does not select a forum. If you need a forum, add one and name the result as a variant.

## What it is not

- Not an OSI-approved open source licence (the Open Source Definition forbids discrimination by
  person or field of use, OSD §5 and §6).
- Not FSF Free Software, not Debian-main, not Fedora-acceptable.
- Not a morally or politically neutral instrument: it is a position about who should get public
  work, expressed as a licence.
- Not legal advice. Before relying on it commercially, have a lawyer in your jurisdiction read it
  with your facts.
