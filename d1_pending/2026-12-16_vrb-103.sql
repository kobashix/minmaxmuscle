-- MinMaxMuscle D1 Inserts — 2026-12-16
-- Database: ffdc0a4e-5374-4a7c-bcae-1fb58188a774
-- Compound: VRB-103 (Verdiva Bio)
-- Discovery trigger: Phase 1 first-in-human trial initiated July 2026 (NCT07628127);
--   preclinical data showing superior potency vs. eloralintide and cagrilintide presented
--   at EASD 2026 (September 2026). First known once-weekly oral amylin peptide analog in
--   human clinical testing. Initial Phase 1 data guided by Verdiva Bio for end of 2026.
--   Sources:
--     Phase 1 initiation: https://www.biospace.com/press-releases/verdiva-bio-initiates-phase-1-study-of-vrb-103-a-selective-oral-amylin-peptide-analog-with-weekly-dosing-potential
--     EASD 2026 preclinical: https://www.biospace.com/press-releases/verdiva-bio-presents-preclinical-data-on-vrb-103-a-selective-oral-amylin-peptide-analog-at-62nd-easd-annual-meeting
--     ClinicalTrials.gov NCT07628127: https://clinicaltrials.gov/study/NCT07628127
-- Apply via: wrangler d1 execute ffdc0a4e-5374-4a7c-bcae-1fb58188a774 --file d1_pending/2026-12-16_vrb-103.sql
-- Or via Cloudflare Dashboard > D1 > ffdc0a4e-5374-4a7c-bcae-1fb58188a774 > Console
-- NOTE: Run AFTER all prior INSERT files (chronological through 2026-12-15_na-931.sql)

-- ============================================================
-- PEPTIDE: VRB-103
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'VRB-103',
  'vrb-103',
  'Metabolic & Weight Loss',
  'First oral once-weekly amylin receptor agonist peptide in human clinical testing; Phase 1 initiated July 2026 (NCT07628127); preclinical data at EASD 2026 showing superior potency vs. eloralintide and cagrilintide across all three human amylin receptor subtypes; developed by Verdiva Bio',
  'VRB-103 is an investigational oral amylin peptide analog developed by Verdiva Bio for the treatment of obesity. It is the first known once-weekly oral amylin receptor agonist to enter human clinical testing. A Phase 1 first-in-human trial (NCT07628127) dosed its first participant in late July 2026, assessing safety, tolerability, pharmacokinetics and pharmacodynamics of VRB-103 alone and in combination with oral ecnoglutide (VRB-101, an oral GLP-1 agonist also developed by Verdiva Bio). Initial Phase 1 data are guided by the company for end of 2026.

Mechanism of Action: Amylin is a 37-amino-acid peptide hormone co-secreted with insulin by pancreatic beta cells. It signals satiety, suppresses postprandial glucagon, delays gastric emptying, and reduces food intake — complementary but non-redundant to GLP-1 receptor pathways. The amylin receptor is a heterodimeric complex of the calcitonin receptor (CTR) with one of three receptor activity-modifying proteins (RAMP1, RAMP2, or RAMP3), forming AMY1, AMY2, and AMY3 receptor subtypes respectively. VRB-103 is designed to selectively target all three amylin receptor subtypes while minimizing agonism at the calcitonin receptor alone — a selectivity profile intended to deliver amylin-mediated satiety signaling with reduced off-target effects from pure CTR activation. Preclinical data presented at the 62nd EASD Annual Meeting (September 2026) demonstrated that VRB-103 exhibited greater in vitro potency than both eloralintide (Eli Lilly, selective amylin agonist, Phase 3) and cagrilintide (Novo Nordisk, amylin analog, Phase 3) across all three human amylin receptor subtypes (AMY1, AMY2, AMY3).

Clinical Program: The Phase 1 study NCT07628127 is a randomized, double-blind, placebo-controlled first-in-human trial in participants with obesity or overweight. It evaluates VRB-103 as a monotherapy and in combination with oral ecnoglutide (VRB-101). The combination arm leverages the complementary and non-redundant mechanisms of amylin receptor agonism (satiety/gastric emptying) and GLP-1 receptor agonism (appetite suppression/insulin secretion). An established Phase 1 combination study alongside the EVOLVE-2 Phase 2b completion for VRB-101 positions Verdiva Bio to pursue a dual oral combination strategy for obesity — both compounds once-weekly and both taken orally, which no currently approved or late-stage obesity drug offers.

Strategic Context: Existing amylin analogs face injection burdens: pramlintide (Symlin, FDA approved 2005) requires subcutaneous injection before each meal; cagrilintide (Novo Nordisk) requires once-weekly subcutaneous injection; eloralintide (Lilly) is a subcutaneous injectable. If VRB-103 achieves clinically meaningful oral bioavailability with once-weekly dosing — as the preclinical profile suggests is feasible — it would represent the first orally bioavailable amylin-class obesity drug, addressing the injection-aversion barrier that has historically limited amylin-based treatment adoption. CagriSema (cagrilintide + semaglutide co-injection, Novo Nordisk) has demonstrated additive efficacy from amylin + GLP-1 dual targeting; VRB-103 + VRB-101 would pursue the same pharmacological hypothesis in a fully oral, once-weekly format.

No human efficacy data have been published as of December 2026. All preclinical data are from company-conducted or company-presented in vitro and receptor binding assays. The Phase 1 trial is focused on safety and PK, not weight loss. Research compound for educational purposes only.

Research compounds discussed for educational purposes. Not FDA-approved for human use. Consult a healthcare provider before use.',
  NULL,
  'Phase 1 Clinical',
  'Oral amylin peptide analog; selective amylin receptor agonist targeting CTR+RAMP1/2/3 heterodimers (AMY1, AMY2, AMY3); once-weekly oral dosing potential; superior in vitro potency vs. eloralintide and cagrilintide in preclinical assays (EASD 2026); Phase 1 NCT07628127 initiated July 2026; developed by Verdiva Bio (Forbion-backed); oral delivery technology platform; peptide class',
  'https://www.biospace.com/press-releases/verdiva-bio-initiates-phase-1-study-of-vrb-103-a-selective-oral-amylin-peptide-analog-with-weekly-dosing-potential,https://www.biospace.com/press-releases/verdiva-bio-presents-preclinical-data-on-vrb-103-a-selective-oral-amylin-peptide-analog-at-62nd-easd-annual-meeting,https://clinicaltrials.gov/study/NCT07628127,https://www.ddw-online.com/verdiva-bio-initiates-phase-i-study-of-obesity-drug-43196-202607/',
  90,
  '2026-12-16',
  NULL
);

-- ============================================================
-- FAQs: VRB-103 (3 questions)
-- ============================================================

-- FAQ 1: Differentiation from injectable amylin analogs
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'How does VRB-103 differ from injectable amylin analogs like cagrilintide and eloralintide?',
  'VRB-103 is the first oral amylin receptor agonist peptide to enter human clinical testing, which distinguishes it from every other amylin-class drug in development. All existing amylin analogs require injection: pramlintide (FDA approved) requires subcutaneous injection before each meal; cagrilintide (Novo Nordisk, Phase 3) is a once-weekly subcutaneous injection; eloralintide (Eli Lilly, Phase 3) is also administered subcutaneously. The injection burden has historically limited amylin-class drugs — pramlintide is rarely used despite FDA approval, partly due to its inconvenient 3x/day injection schedule. VRB-103 is designed with once-weekly oral dosing potential using a proprietary oral delivery platform, which would eliminate the injection barrier if human PK data confirm adequate oral bioavailability. Mechanistically, VRB-103 also differs in its receptor selectivity profile: preclinical data presented at EASD 2026 showed greater in vitro potency than both cagrilintide and eloralintide across all three human amylin receptor subtypes (AMY1, AMY2, AMY3). The practical relevance of this potency advantage in humans will not be known until efficacy data from the Phase 1/2 program are published.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'vrb-103'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 2: Current clinical trial status
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What are the current clinical trial results for VRB-103?',
  'As of December 2026, no human efficacy data for VRB-103 have been published. Verdiva Bio dosed the first participant in a Phase 1 first-in-human trial (NCT07628127) in late July 2026. The trial is a randomized, double-blind, placebo-controlled study in participants with obesity or overweight, evaluating VRB-103 alone and in combination with oral ecnoglutide (VRB-101). Initial Phase 1 safety and pharmacokinetic data are expected by the company by end of 2026. The Phase 1 trial primary endpoints are safety and tolerability — not weight loss efficacy; the first evidence of weight loss potential in humans will likely come from a later Phase 2 program. The existing evidence base consists of: (1) preclinical receptor binding and in vitro potency assays showing superiority over cagrilintide and eloralintide, presented at EASD 2026; (2) the established efficacy of amylin receptor agonism as a pharmacological class, demonstrated by pramlintide, cagrilintide, and eloralintide in human trials; (3) additive efficacy signal from the CagriSema combination (amylin + GLP-1) in Novo Nordisk''s Phase 2 and 3 program. VRB-103''s entry into the clinic as an oral compound is the signal to watch — if oral bioavailability is confirmed and the Phase 1 safety profile is clean, the compound moves into a Phase 2 efficacy study.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'vrb-103'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 3: Why oral amylin matters
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'Why does oral amylin receptor activation matter for weight loss research?',
  'Amylin receptor agonism produces weight loss through mechanisms that are distinct from and additive to GLP-1 receptor agonism — which is why the CagriSema combination (cagrilintide + semaglutide, Novo Nordisk) showed up to 22.7% weight loss in Phase 2b, substantially more than semaglutide alone. Amylin suppresses appetite primarily through area postrema signaling in the brainstem (a structure outside the blood-brain barrier, making amylin a natural gut-brain signal), slows gastric emptying to extend satiety, and suppresses postprandial glucagon — complementary to but not duplicating GLP-1 pathways. Combining amylin and GLP-1 receptor agonism therefore hits two distinct neural circuits and produces greater weight loss than either mechanism alone. The limitation of amylin drugs has always been delivery: amylin and its analogs are peptides that degrade in the gastrointestinal tract before reaching systemic circulation, which is why all clinical-stage amylin analogs have required injection. VRB-103 is designed to solve this with an oral delivery technology, potentially making the amylin + GLP-1 dual mechanism available to patients unwilling to inject. If VRB-103 + VRB-101 (oral ecnoglutide) produces additive weight loss comparable to injectable CagriSema, an all-oral once-weekly amylin + GLP-1 stack would represent a significant advance in obesity pharmacotherapy — directly relevant to the MinMaxMuscle audience interested in body composition and metabolic health without the injection burden.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'vrb-103'),
  (SELECT MAX(id) FROM FAQs);
