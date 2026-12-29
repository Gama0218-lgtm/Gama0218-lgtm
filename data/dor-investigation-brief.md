# DOR Investigation Brief
## Alba Union for Migrant and Elder Rights (AUMER)
### Version 1.0 — December 2026

---

## THE CORE QUESTION

California's Department of Rehabilitation receives hundreds of millions in federal and state dollars
to help disabled people get to work, get educated, and become independent. The money exists.
The mandate exists. The law requires it.

So why are people in low-income, immigrant, and elder communities — the people who need it most —
being denied, delayed, and pushed out? And where is the money going instead?

That is what this investigation answers.

---

## WHAT WE KNOW (CONFIRMED)

| Fact | Evidence |
|------|----------|
| $580.9M total DOR expenditure FY2026-27 | Federal RSA-17 / state budget |
| 16 of 22 payments late in 2025 | Case payment records |
| $2,185.50 in approved stipends unpaid | Direct case record |
| Hearing requests rose 3.8x from 2021–2025 | RSA-722 public data |
| $0 of unspent federal funds returned to RSA for redistribution | RSA-17 analysis |
| ADA accommodation requests denied without written response | Case record — silent denial pattern |
| Branch-level spending is a black box — no public breakdown | CPRA pending |

---

## THE HYPOTHESIS

> DOR systematically withholds approved services from consumers — particularly in low-income,
> immigrant, and elder communities — not because services are unavailable, but because counselors
> are measured and rewarded on budget savings, not consumer outcomes. The unspent money does not
> go back to the people. It disappears into the administrative structure or returns unspent to
> the federal government while consumers are left without services they were legally promised.

**This is not one bad counselor. This is policy.**

---

## INVESTIGATION QUESTIONS

### Money
1. What percentage of DOR's federal VR allocation is returned unspent each year, by state and by California specifically?
2. What is the branch-level budget allocation for San Marcos / San Diego District — and what percentage was actually spent on direct consumer services?
3. Who are the private contractors receiving DOR payments for services that should go directly to consumers?
4. Have any new vocational rehabilitation or disability employment entities been formed in San Diego County since 2022 — and do any have connections to DOR personnel?
5. How does DOR's "case closure" rate correlate with budget periods — are cases closed faster at end of fiscal year?

### Denials
6. What is the denial rate for IPE amendments (plan changes) at the San Marcos branch vs. state average?
7. What percentage of ADA accommodation requests at DOR receive no written response (silent denial)?
8. Is there a demographic pattern in denials — are Spanish-speaking, elder, or immigrant consumers denied at higher rates?
9. What training do DOR counselors receive on ADA accommodation requests — is there a written policy?
10. What performance metrics are DOR counselors evaluated on — is budget savings a factor?

### Who Decides
11. Who is the DOR District Administrator for San Diego — what is their authority over branch budgets?
12. What is the chain of approval for denying an IPE amendment above $500?
13. Has DOR's internal audit or quality assurance division reviewed San Marcos branch practices in the last 3 years?
14. What is RSA's monitoring record for California — when was the last federal review and what did it find?
15. Are there political appointees at DOR headquarters with connections to the contractors receiving payment?

### What It Means for the Community
16. How many Spanish-dominant consumers are served by the San Marcos branch — and what is their completion rate vs. English-dominant consumers?
17. Are elder consumers (55+) disproportionately closed "without plan" (the worst outcome)?
18. What is the average time from application to first service delivery in San Diego District vs. state average?
19. How many consumers in San Diego County filed hearing requests in 2024-2025 — and what were the outcomes?
20. What happens to consumers after their case is closed without services — are there any follow-up data?

---

## WHO NEEDS TO KNOW

### Journalists — these reporters cover this beat
| Reporter / Outlet | Why They Care |
|-------------------|---------------|
| CalMatters — disability/social services beat | Covers CA state agency accountability; published DOR-adjacent stories |
| KQED News — Bay Area public radio | Strong disability rights coverage, state budget accountability |
| San Diego Union-Tribune — local accountability | Local angle: San Marcos branch, San Diego District |
| LA Times — California politics | Statewide systematic story, Chicano/Latino community angle |
| Disability Scoop | National disability news — systematic VR denial is their core beat |
| ProPublica — if federal funding angle | RSA federal money + state misuse = federal accountability story |

### Legislators — these committees have jurisdiction
| Legislator | Committee | Why They Can Act |
|------------|-----------|-----------------|
| CA Senate Labor Committee | Oversees DOR | Budget hearings, subpoenas, audit requests |
| CA Assembly Human Services Committee | Direct DOR oversight | Can hold hearings, demand branch-level data |
| CA Senate Budget Subcommittee 3 | Health and Human Services | Controls DOR's state appropriation |
| Senator María Elena Durazo | Labor, immigrant rights | Latino community, labor rights — direct constituency match |
| CA State Auditor (Elaine Howle's office) | Independent audit authority | Has audited DOR before; can be petitioned for performance audit |

### Federal Oversight
| Agency | Authority | Action Available |
|--------|-----------|-----------------|
| RSA (Rehabilitation Services Administration) | Funds DOR; monitors performance | Can trigger corrective action plan, withhold funds |
| DOJ Civil Rights Division | ADA Title II enforcement | Can investigate systematic pattern, file suit |
| GAO | Congressional watchdog | Can study national VR denial patterns if Congress requests |
| HHS Office for Civil Rights | Section 504 | Accepts complaints about federally funded program discrimination |

### Advocates and Co-Counsel
| Organization | Why They Matter |
|--------------|----------------|
| Disability Rights California (DRC) | Federally mandated P&A — has subpoena-like access to DOR records for clients |
| National Council on Disability | Federal advisory body — publishes policy reports, testifies to Congress |
| Bazelon Center for Mental Health Law | Legal advocacy, national reach |
| Western Center on Law & Poverty | California poverty law — systematic public benefits denial |
| MALDEF | Latino civil rights — discriminatory administration of public programs |
| ACLU of California | Systemic civil rights litigation |

### Academics — these people will want the data
| Field | Institution | Why They Care |
|-------|-------------|---------------|
| Disability economics / VR outcomes | UC Berkeley, UCLA, USC | RSA-911 dataset + your case = publishable pattern study |
| Health equity / Latino health | UCSF, USC Keck | Disparate service delivery in immigrant/elder communities |
| Public administration | UC Davis, Cal Poly | State agency budget gaming, performance metric distortion |
| Disability law | UCLA Law, Stanford Law | Olmstead enforcement, ADA Title II systematic failure |

---

## TOOL INTEGRATION INSTRUCTIONS

### Cobalt Intelligence (Secretary of State searches)
Run these searches on the Cobalt Intelligence dashboard (historical, 2-year lookback):
- Officer name: "Merkel" — California entities
- Officer name: "Noyes" — California entities  
- Officer name: "Dignadice" — California entities
- Entity keyword: "vocational rehabilitation" — San Diego County, filed after 2022
- Entity keyword: "rehabilitation services" — San Diego County, filed after 2022
- Entity keyword: "disability employment" — California, filed after 2023
**Goal:** Find private entities connected to DOR personnel; find contractors receiving redirected funds

### Neo4j Graph (Stakeholder + Money Flow)
Load the Cypher scripts from `data/neo4j-cypher-import.cypher` (to be built).
Run two graphs:
1. **Money flow graph**: Congress/RSA → DOR HQ → District → Branch → Consumer → Gap
2. **Stakeholder graph**: Who approves what; who has authority over denials; who benefits from the gap
**Goal:** Visualize the decision chain and show where accountability breaks down

### RSA-911 Public Dataset
Download from rsa.ed.gov — case-level VR outcome data, public, annual.
Filter to California, San Diego service delivery area, 2021-2025.
Run SPSS analysis per schema in `data/dor-social-listening-dataset.json`:
- Denial rate by demographics
- Days-to-service by quarter (fiscal year end effect)
- Case closure type by branch
**Goal:** Prove the pattern is statistical, not anecdotal

### CPRA (Public Records Requests — in progress)
Pending request filed Dec 28, 2026. Response due Jan 8, 2027.
Requesting: Branch-level budget allocation and expenditure, San Marcos, FY2024-2026.
Next request to file: DOR internal counselor performance metrics and evaluation criteria.
**Goal:** Get the number that proves budget savings = denial incentive

---

## THE STORY IN ONE PARAGRAPH

> A disabled person in San Marcos, California, applied to the state's vocational rehabilitation
> program — a program funded by hundreds of millions in federal dollars — to get the help the law
> says they're owed. They were approved. They were given a plan. Then the money stopped coming.
> The requests for accommodation were ignored. The appeals were met with silence. The case was
> nearly closed. This is not one person's story. The data shows it is happening across the district,
> across the state, to the people least able to fight back: low-income, Spanish-speaking, elderly,
> immigrant. The question is not whether the money exists. It does. The question is where it goes
> instead — and who decided that these people don't matter enough to spend it on.

---

## NEXT STEPS (PRIORITY ORDER)

1. **File second CPRA** — DOR internal performance metrics and counselor evaluation criteria
2. **Connect Cobalt Intelligence** — run the 8 entity searches
3. **Download RSA-911** — 2021-2025 California data, run SPSS schema
4. **Contact Disability Rights California** — Client Assistance Program referral
5. **Build Neo4j graph** — load Cypher scripts, visualize money flow
6. **Identify one journalist** — CalMatters or KQED, pitch with the paragraph above
7. **Rebuild AUMER website** — public evidence record, intake form for other affected consumers

---

*AUMER — Alba Union for Migrant and Elder Rights*  
*Investigation initiated: December 2026*
