// ============================================================================
// DOR (California Department of Rehabilitation) Money Flow & Stakeholder Graph
// Neo4j Cypher Import Script — AUMER Investigation (DOR-SANMARCOS-2023)
// ============================================================================

// 1. Federal & State Oversight Nodes
MERGE (rsa:Agency {id: 'RSA'})
SET rsa.name = 'U.S. Dept. of Education — Rehabilitation Services Administration (RSA)',
    rsa.layer = 'Federal',
    rsa.authority = '29 U.S.C. § 701 / 34 CFR Part 361';

MERGE (calhhs:Agency {id: 'CALHHS'})
SET calhhs.name = 'California Health & Human Services Agency (0530)',
    calhhs.secretary = 'Kim Johnson',
    calhhs.undersecretary = 'Corrin Buchanan',
    calhhs.layer = 'State_Executive';

MERGE (dor:Agency {id: 'DOR_HQ'})
SET dor.name = 'California Department of Rehabilitation (Item 5160)',
    dor.fy2024_25_total_usd = 568367000,
    dor.fy2025_26_jan_proposed_usd = 575271000,
    dor.fy2025_26_enacted_revised_usd = 825593000,
    dor.fy2025_26_federal_0890_revised_usd = 725592000,
    dor.fy2026_27_enacted_usd = 580935000,
    dor.oos_effective_date = '2026-08-31',
    dor.oos_open_categories = '0 of 3';

// 2. DOR Executive Leadership (Verified via dor.ca.gov/Home/ExecutiveTeam)
MERGE (rutledge:Person:Executive {id: 'EXEC_RUTLEDGE'})
SET rutledge.name = 'Kim Rutledge',
    rutledge.role = 'Director',
    rutledge.prior = 'DOR Leg & Comms (2022-25); CDSS (2016-22); UDW AFSCME Local 3930 (2012-16)';

MERGE (pelbath:Person:Executive {id: 'EXEC_PELBATH'})
SET pelbath.name = 'Sue Pelbath',
    pelbath.role = 'Chief Programs Officer';

MERGE (duron:Person:Executive {id: 'EXEC_DURON'})
SET duron.name = 'Victor Duron',
    duron.role = 'Chief Operations Officer';

MERGE (allen:Person:Executive {id: 'EXEC_ALLEN'})
SET allen.name = 'Danté Q. Allen',
    allen.role = 'Acting Deputy Director, VR Employment Division';

MERGE (grove:Person:Executive {id: 'EXEC_GROVE'})
SET grove.name = 'Jessica Grove',
    grove.role = 'Deputy Director, VR Policy and Resources Division';

MERGE (freitas:Person:Executive {id: 'EXEC_FREITAS'})
SET freitas.name = 'Justin Freitas',
    freitas.role = 'Deputy Director, Administrative Services Division';

MERGE (hughes:Person:Executive {id: 'EXEC_HUGHES'})
SET hughes.name = 'Daisy Hughes',
    hughes.role = 'Chief Counsel, Legal Affairs and Regulations';

// 3. District, Branch & Consumer Case Nodes
MERGE (sdd:Office {id: 'SD_DISTRICT'})
SET sdd.name = 'San Diego District Office',
    sdd.address = '7575 Metropolitan Drive, Suite 107, San Diego, CA 92108',
    sdd.phone = '(619) 767-2100';

MERGE (noyes:Person:Official {id: 'DIST_NOYES'})
SET noyes.name = 'Mr. Noyes',
    noyes.role = 'District Administrator — San Diego District';

MERGE (smb:Office {id: 'SM_BRANCH'})
SET smb.name = 'San Marcos Branch — North County Inland (Unit 1) & Coastal (Unit 6)',
    smb.address = '570 Rancheros Drive, Suite 170, San Marcos, CA 92069',
    smb.phone = '(760) 510-4705',
    smb.branch_allocation_usd = null;

MERGE (dignadice:Person:Official {id: 'BRANCH_DIGNADICE'})
SET dignadice.name = 'Ms. Dignadice',
    dignadice.role = 'San Marcos Branch Team Manager';

MERGE (soto:Person:Official {id: 'BRANCH_SOTO'})
SET soto.name = 'Ms. Soto',
    soto.role = 'San Marcos VR Counselor';

MERGE (c:Case {id: 'DOR-SANMARCOS-2023'})
SET c.approved_stipends_usd = 2893.80,
    c.paid_stipends_usd = 708.30,
    c.unresolved_stipends_usd = 2185.50,
    c.late_payments_2025 = '16 of 22',
    c.late_payments_2026 = '4 of 16',
    c.open_ada_issues = 6,
    c.total_violations = 28;

// 4. Legislative, Advisory & Advocacy Nodes
MERGE (asm_sub2:Committee {id: 'ASM_SUB2'})
SET asm_sub2.name = 'Assembly Budget Subcommittee No. 2 on Human Services',
    asm_sub2.chair = 'Dr. Corey Jackson';

MERGE (sen_sub3:Committee {id: 'SEN_SUB3'})
SET sen_sub3.name = 'Senate Budget Subcommittee No. 3 on Health and Human Services',
    sen_sub3.chair = 'Sen. Caroline Menjivar';

MERGE (drc:Advocate {id: 'DRC_CAP'})
SET drc.name = 'Disability Rights California — Client Assistance Program (CAP)',
    drc.san_diego_cap_advocate = 'Ivan Guillen (also SRC Immediate Past Chair)',
    drc.phone = '800-776-5746';

MERGE (farias:Legislator {id: 'ASM_FARIAS'})
SET farias.name = 'Assemblymember Sergio Farias',
    farias.office = '2420 Vista Way Suite 112, Oceanside';

// 5. Relationships (Money Flow & Decision Chain)
MERGE (rsa)-[:FUNDS_FEDERAL_TRUST_0890 {fy25_26_revised_usd: 725592000, fy26_27_usd: 477836000}]->(dor)
MERGE (calhhs)-[:OVERSEES]->(dor)
MERGE (asm_sub2)-[:REVIEWS_BUDGET_ITEM_5160]->(dor)
MERGE (sen_sub3)-[:REVIEWS_BUDGET_ITEM_5160]->(dor)
MERGE (dor)-[:LED_BY]->(rutledge)
MERGE (rutledge)-[:SUPERVISES]->(pelbath)
MERGE (rutledge)-[:SUPERVISES]->(duron)
MERGE (rutledge)-[:SUPERVISES]->(allen)
MERGE (rutledge)-[:SUPERVISES]->(grove)
MERGE (rutledge)-[:SUPERVISES]->(freitas)
MERGE (rutledge)-[:SUPERVISES]->(hughes)
MERGE (allen)-[:OVERSEES_VR_DISTRICTS]->(sdd)
MERGE (sdd)-[:ADMINISTERED_BY]->(noyes)
MERGE (noyes)-[:ALLOCATES_BUDGET_TO {status: 'BLACK_BOX_CPRA_PENDING'}]->(smb)
MERGE (smb)-[:MANAGED_BY]->(dignadice)
MERGE (dignadice)-[:SUPERVISES]->(soto)
MERGE (soto)-[:CASE_COUNSELOR {late_2025: '16/22', late_2026: '4/16', unpaid_usd: 2185.50}]->(c)
MERGE (drc)-[:REPRESENTS_AND_AUDITS]->(c)
MERGE (farias)-[:CONSTITUENT_INQUIRY]->(smb);
