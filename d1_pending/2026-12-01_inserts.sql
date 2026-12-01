-- MinMaxMuscle D1 Inserts — 2026-12-01
-- Database: ffdc0a4e-5374-4a7c-bcae-1fb58188a774
-- Schema: actual column names confirmed from functions/peptides/[slug].js
-- Compounds: ASC36 (oral amylin receptor peptide agonist — Ascletis, Phase 1 US)
-- Discovery trigger: Systematic backfill of Ascletis oral amylin pipeline. ASC36 began US Phase I
--   in September 2026 and was missed in all prior discovery runs. Its sibling ASC37i (injectable
--   triple agonist) was added in prior runs; ASC36 completes the coverage. The compound is a
--   genuine peptide (amylin receptor peptide agonist) using Ascletis's POTENT oral delivery
--   platform. Phase 1 (86 participants, SAD/MAD) is underway. The companion oral quadruple agonist
--   ASC36_37o FDC submitted its IND on November 17, 2026 — expected FDA response ~December 17.
-- Apply via: wrangler d1 execute ffdc0a4e-5374-4a7c-bcae-1fb58188a774 --file d1_pending/2026-12-01_inserts.sql
-- Or via Cloudflare Dashboard > D1 > ffdc0a4e-5374-4a7c-bcae-1fb58188a774 > Console
-- NOTE: Run AFTER all prior INSERT files in chronological order through 2026-11-30_inserts.sql

-- ============================================================
-- PEPTIDE: ASC36
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'ASC36',
  'asc36',
  'Metabolic & Weight Loss',
  'First oral amylin receptor peptide agonist in US Phase 1; non-incretin mechanism for obesity; uses POTENT oral delivery technology; 86-participant SAD/MAD study underway; NHP preclinical data show 6–8% oral bioavailability and up to 13.2% weight reduction after 7 days of once-daily dosing',
  'ASC36 is a proprietary oral amylin receptor peptide agonist developed by Ascletis Pharma Inc. for the treatment of obesity. It is the first oral peptide candidate targeting the amylin receptor to enter US clinical trials — advancing a mechanistic pathway that is entirely distinct from the GLP-1R, GIPR, and GCGR incretin routes underlying every other currently approved or late-stage obesity drug.

What Is ASC36?: ASC36 is an oral tablet formulation of a novel amylin receptor peptide agonist discovered in-house by Ascletis using its AI-assisted Structure-Based Drug Discovery (AISBDD) platform. The amylin receptor — formally the calcitonin receptor in complex with receptor activity-modifying proteins (RAMPs) — is activated by amylin (islet amyloid polypeptide / IAPP), an endogenous pancreatic hormone co-secreted with insulin. In healthy individuals, amylin suppresses glucagon secretion, slows gastric emptying, and reduces food intake through central satiety signaling in the hypothalamus and brainstem. These effects are complementary to but mechanistically independent of GLP-1 receptor signaling. ASC36 is designed to selectively activate this amylin pathway via oral administration — something previously impossible with amylin analogs (like pramlintide and investigational injectables) due to rapid proteolytic degradation in the GI tract.

POTENT Delivery Technology: The key enabling innovation for ASC36 is Ascletis''s proprietary POTENT (Peptide Oral Transport ENhancement Technology) platform. This formulation technology addresses the core challenge of oral peptide delivery: peptides are typically degraded by proteolytic enzymes in the GI lumen before absorption, and what survives faces poor intestinal membrane permeability. POTENT is designed to protect the peptide from enzymatic degradation and to enhance membrane transport. In non-human primate (NHP) studies, ASC36 achieved an absolute oral bioavailability of 6–8% at steady state — a meaningful figure for a peptide drug, comparable to oral semaglutide''s ~1% bioavailability in humans. The same platform underlies Ascletis''s oral GLP-1R/GIPR/GCGR triple agonist candidate (ASC37, oral) and the oral quadruple agonist fixed-dose combination ASC36_37o FDC.

Mechanism of Action: ASC36 targets the amylin receptor complex (calcitonin receptor + RAMP1, RAMP2, or RAMP3), which mediates the following satiety-relevant effects:
- Central satiety signaling: amylin receptor agonism activates the area postrema, nucleus of the solitary tract, and lateral parabrachial nucleus — brainstem satiety centers that signal fullness and reduce caloric intake without direct GLP-1R engagement
- Glucagon suppression: inhibits post-meal glucagon release, reducing hepatic glucose output — a glycemic benefit distinct from insulin sensitization
- Gastric emptying delay: slows gastric emptying rate, extending nutrient transit time and prolonging satiety
- Hypothalamic effects: signals through central amylin receptors in the arcuate nucleus, adding to overall caloric intake suppression via leptin-independent pathways
Because the amylin receptor and GLP-1 receptor operate through partially overlapping but distinct downstream pathways, amylin-GLP-1 combination therapies (like injectable cagrilintide + semaglutide = CagriSema) show additive weight loss efficacy beyond either alone. ASC36 is designed to bring amylin receptor agonism into an all-oral obesity regimen, potentially as monotherapy or as the amylin component of a fixed-dose oral combination with a GLP-1/GIP agonist.

Preclinical Data (NHP and Rat): In NHP studies conducted by Ascletis and disclosed in regulatory filings and investor communications:
- Oral bioavailability: 6–8% at steady state following once-daily oral dosing
- Elimination half-life: 116–167 hours (4.8–7.0 days) in NHPs — consistent with potential for once-weekly or less-frequent dosing
- Weight reduction: once-daily oral dosing for 7 days produced mean body weight reductions of up to 13.2% from baseline, with statistically significant reductions in food intake
- Comparison to injectable amylin analogs: in a head-to-head rat study, subcutaneous ASC36 produced approximately 32% greater relative body weight reduction than eloralintide (injectable amylin analog in Phase 1) and approximately 91% greater reduction than petrelintide (injectable amylin analog in Phase 1) after 7 days
All preclinical data are company-generated figures from NHP and rodent models. No peer-reviewed independent preclinical publication was identified. Human data from the Phase 1 SAD/MAD study are expected by end of 2026.

Phase 1 Clinical Program: The US Phase 1 study of oral ASC36 tablets was initiated in September 2026 following FDA Investigational New Drug (IND) clearance. The trial design:
- Design: Randomized, double-blind, placebo-controlled, single and multiple ascending dose (SAD/MAD)
- Endpoints: Safety, tolerability, pharmacokinetics (PK), pharmacodynamics (PD)
- Sample size: 86 participants
- Population: Adults with obesity (BMI ≥30) or overweight (BMI ≥27) with at least one weight-related comorbidity
- Expected topline human PK data: by end of 2026 (per company guidance)
Notably, Ascletis has separately submitted an IND for the oral quadruple agonist fixed-dose combination ASC36_37o FDC (combining ASC36 amylin agonism with ASC37 GLP-1R/GIPR/GCGR triple agonism in a single oral tablet) on November 17, 2026. FDA''s 30-day IND review window runs through approximately December 17, 2026.

Pipeline Context — Amylin Analogs: This site''s database includes two other injectable amylin receptor peptide agonists — eloralintide (BI 456906, Phase 1) and petrelintide (AM833, Phase 2) — both administered subcutaneously. ASC36 is distinct from these in that it targets oral delivery, potentially removing the injection burden that has historically limited amylin-class drugs. Pramlintide (Symlin), the only FDA-approved amylin analog (2005), requires subcutaneous injection before each meal. An oral amylin agonist would represent a step-change improvement in usability for the amylin class.

Research compounds discussed for educational purposes. Not FDA-approved for human use where applicable. Consult a healthcare provider before use.',
  'Oral amylin peptide, POTENT amylin agonist, Ascletis oral amylin, ASC36 oral tablet',
  'Phase 1 Clinical',
  'Proprietary amylin receptor peptide agonist; oral tablet formulation using POTENT (Peptide Oral Transport ENhancement Technology) platform; discovered using AI-assisted structure-based drug design (AISBDD); target: amylin receptor complex (calcitonin receptor + RAMP1/2/3); absolute oral bioavailability 6–8% at steady state in NHPs; NHP elimination half-life 116–167 hours (4.8–7 days); once-daily oral dosing in NHPs: up to 13.2% mean body weight reduction after 7 days; subcutaneous ASC36 in rats: ~32% greater relative weight reduction vs eloralintide and ~91% greater vs petrelintide after 7 days; Phase 1 US: 86 participants, SAD/MAD, safety/tolerability/PK/PD endpoints, initiated September 2026; topline human PK data expected end-2026; companion product ASC36_37o FDC (oral quadruple agonist: amylin+GLP-1R+GIPR+GCGR) IND submitted Nov 17, 2026',
  'https://biospectrumasia.com/news/98/28343/ascletis-starts-us-phase-i-trial-of-oral-amylin-agonist-asc36-for-obesity.html (Phase 1 start, September 2026),https://www.biospace.com/press-releases/ascletis-selects-oral-amylin-receptor-peptide-agonist-asc36-for-clinical-development (development candidate selection),https://www.biopharminternational.com/view/ascletis-begins-phase-i-studies-of-amylin-agonist-asc36-and-its-glp-1-gip-co-formulation-for-obesity (Phase 1 initiation coverage),https://www.rttnews.com/3689088/ascletis-initiates-u-s-phase-i-study-of-oral-asc36-for-obesity.aspx (Phase 1 US initiation)',
  79,
  '2026-12-01',
  NULL
);

-- ============================================================
-- FAQs: ASC36 (3 questions)
-- ============================================================

-- FAQ 1
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is ASC36 and how is it different from other obesity peptides?',
  'ASC36 is a proprietary oral amylin receptor peptide agonist developed by Ascletis Pharma. It targets the amylin receptor — a satiety signaling receptor in the brain and pancreas that is entirely distinct from the GLP-1R, GIPR, and GCGR incretin receptors underlying approved obesity drugs like semaglutide and tirzepatide. The key differentiator is delivery: ASC36 is formulated as an oral tablet using Ascletis''s POTENT (Peptide Oral Transport ENhancement Technology) platform, achieving 6–8% oral bioavailability in non-human primates. This compares favorably to oral semaglutide (~1% bioavailability in humans) and far exceeds earlier oral peptide attempts. Because it activates a different satiety pathway, ASC36 may offer complementary or additive effects when combined with GLP-1R agonists — which is exactly the rationale behind the companion oral quadruple agonist fixed-dose combination ASC36_37o FDC, whose IND was submitted to the FDA in November 2026.'
);

-- FAQ 2
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What preclinical evidence exists for ASC36, and when is human data expected?',
  'All currently available ASC36 efficacy data are from company-conducted preclinical studies in non-human primates and rats. Key findings include: oral bioavailability of 6–8% at steady state; half-life of 116–167 hours (4.8–7 days) in NHPs, consistent with potential once-weekly dosing; and up to 13.2% mean body weight reduction after 7 days of once-daily oral dosing in NHPs. In a direct rat comparison, subcutaneous ASC36 reduced body weight approximately 32% more than the injectable amylin candidate eloralintide and approximately 91% more than the injectable amylin candidate petrelintide over 7 days. Human data are expected from the ongoing US Phase 1 single- and multiple-ascending-dose study (86 participants; initiated September 2026), with topline pharmacokinetic and safety results guided by Ascletis for end of 2026. No independent peer-reviewed preclinical publication has been confirmed as of December 2026.'
);

-- FAQ 3
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is the amylin receptor and why is it relevant to obesity?',
  'The amylin receptor is formed by the calcitonin receptor (CTR) in complex with receptor activity-modifying proteins (RAMPs 1, 2, or 3), creating a family of receptor subtypes expressed in brain regions including the area postrema, nucleus of the solitary tract, and arcuate nucleus — all of which regulate food intake and energy balance. Its natural ligand, amylin (also known as islet amyloid polypeptide / IAPP), is a 37-amino acid pancreatic peptide co-secreted with insulin in response to meals. Amylin suppresses post-meal glucagon, slows gastric emptying, and signals satiety through the brainstem and hypothalamus. In people with type 2 diabetes and obesity, amylin secretion is typically impaired or absent, contributing to hyperphagia and postprandial hyperglycemia. Pramlintide (Symlin) — an FDA-approved injectable amylin analog since 2005 — demonstrated the clinical relevance of this pathway for appetite suppression, but required injection before each meal, limiting adoption. ASC36 is designed as the first oral amylin receptor peptide agonist, potentially restoring amylin-pathway satiety signaling in a convenient daily tablet without injection.'
);

-- ============================================================
-- Junction table: link FAQs to ASC36
-- (using SELECT subqueries because IDs are auto-assigned)
-- ============================================================
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT p.id, f.id FROM Peptides p, FAQs f
WHERE p.slug = 'asc36'
  AND f.question = 'What is ASC36 and how is it different from other obesity peptides?';

INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT p.id, f.id FROM Peptides p, FAQs f
WHERE p.slug = 'asc36'
  AND f.question = 'What preclinical evidence exists for ASC36, and when is human data expected?';

INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT p.id, f.id FROM Peptides p, FAQs f
WHERE p.slug = 'asc36'
  AND f.question = 'What is the amylin receptor and why is it relevant to obesity?';
