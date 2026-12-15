-- MinMaxMuscle D1 Inserts — 2026-12-15
-- Database: ffdc0a4e-5374-4a7c-bcae-1fb58188a774
-- Compound: NA-931 (Biomed Industries)
-- Discovery trigger: Phase 2 results presented at EASD 2025 (September 2025); first oral quadruple peptide agonist
--   with IGF-1R targeting alongside GLP-1R/GIPR/GCGR. ClinicalTrials.gov: NCT06564753 (Phase 2, completed).
--   EASD 2025 coverage: https://www.pharmaceutical-technology.com/analyst-comment/easd-2025-na-931-obese-patients/
--   ClinicalTrials.gov: https://clinicaltrials.gov/study/NCT06564753
-- Apply via: wrangler d1 execute ffdc0a4e-5374-4a7c-bcae-1fb58188a774 --file d1_pending/2026-12-15_na-931.sql
-- Or via Cloudflare Dashboard > D1 > ffdc0a4e-5374-4a7c-bcae-1fb58188a774 > Console
-- NOTE: Run AFTER all prior INSERT files (chronological through 2026-12-13)

-- ============================================================
-- PEPTIDE: NA-931
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'NA-931',
  'na-931',
  'Metabolic & Weight Loss',
  'Oral once-daily quadruple peptide agonist targeting GLP-1R, GIPR, GCGR, and IGF-1R; Phase 2 completed (NCT06564753, 125 participants, 13 weeks) reporting 14.8% mean weight loss vs 1.6% placebo; 72% of participants achieved ≥12% body weight reduction; presented EASD 2025; notable IGF-1R component may preserve lean mass',
  'NA-931 is an investigational oral once-daily quadruple peptide agonist developed by Biomed Industries. According to its Phase 2 clinical trial registration (NCT06564753) and conference presentations, NA-931 simultaneously targets four receptors: the GLP-1 receptor (GLP-1R), glucose-dependent insulinotropic polypeptide receptor (GIPR), glucagon receptor (GCGR), and insulin-like growth factor-1 receptor (IGF-1R). The inclusion of IGF-1R agonism is the compound''s most distinctive pharmacological feature and distinguishes it from every other drug in the GLP-1 class — including semaglutide (GLP-1R monotherapy), tirzepatide (GLP-1R/GIPR dual agonist), and retatrutide (GLP-1R/GIPR/GCGR triple agonist).

Mechanism of Action: GLP-1R agonism drives appetite suppression via hypothalamic and brainstem neural pathways, slows gastric emptying, and suppresses postprandial glucagon secretion. GIPR agonism augments glucose-stimulated insulin secretion and may enhance adipocyte lipid utilization and thermogenesis. GCGR agonism increases energy expenditure, stimulates hepatic glucose output, and promotes fatty acid oxidation — this is the same glucagon receptor targeted by retatrutide and DA-1726. IGF-1R agonism is the novel addition: IGF-1 is the primary anabolic effector of growth hormone, stimulating skeletal muscle protein synthesis, promoting cell survival, and potentially counteracting the muscle loss that GLP-1 class drugs can cause during aggressive caloric restriction. If the IGF-1R component is functionally active in humans at the doses studied, NA-931 could represent the first obesity drug designed to simultaneously drive fat loss (via incretin and glucagon mechanisms) while actively preserving or augmenting lean muscle mass (via IGF-1R) — a pharmacological profile directly relevant to body composition optimization.

Phase 2 Clinical Results (EASD 2025): The Phase 2 study NCT06564753 was a 13-week randomized, double-blind, placebo-controlled, parallel-arm trial enrolling 125 adults with obesity or overweight with at least one weight-related comorbidity. The trial began July 19, 2024 and was completed approximately April 2025. Results were presented at the European Association for the Study of Diabetes (EASD) Annual Meeting 2025. The highest dose (150 mg daily) produced a maximum mean weight loss of 14.8%, which was 13.2 percentage points greater than placebo (1.6%). Up to 72% of participants treated with NA-931 achieved ≥12% body weight reduction by week 13, compared with only 2% in the placebo group. The company also reported no muscle loss on NA-931, consistent with the hypothesized muscle-preserving effect of IGF-1R agonism. Adverse events were mostly mild; diarrhoea was reported in 8.1% of NA-931 recipients and 3.2% of placebo recipients.

Clinical Context: A 14.8% mean weight loss at 13 weeks is a remarkable efficacy signal for a Phase 2 trial of this duration. For reference, Phase 3 tirzepatide achieves approximately 20% weight loss but over 72 weeks; the 13-week timeframe of the NA-931 Phase 2 makes direct comparison imperfect. The 72% responder rate for ≥12% weight loss at 13 weeks is exceptionally high and would be unusual for the GLP-1 class at comparable timepoints — these results require replication in a larger, longer study before drawing definitive conclusions. A separate Phase 2 study of NA-931 in combination with tirzepatide has been registered, suggesting Biomed Industries is pursuing both standalone and combination strategies. The peer-reviewed publication of the Phase 2 data has not yet appeared as of December 2026; the available evidence is from EASD conference presentation and clinical trial registry documentation. The IGF-1R agonism mechanism has not been confirmed in peer-reviewed literature as of this writing.

Research compounds discussed for educational purposes. Not FDA-approved for human use. Consult a healthcare provider before use.',
  NULL,
  'Phase 2 Clinical',
  'Oral once-daily peptide; GLP-1R/GIPR/GCGR/IGF-1R quadruple agonist; unique IGF-1R targeting for potential lean mass preservation; 125 participants Phase 2 completed (NCT06564753, 13 weeks); EASD 2025 presentation; developed by Biomed Industries; combination Phase 2 with tirzepatide planned',
  'https://clinicaltrials.gov/study/NCT06564753,https://www.pharmaceutical-technology.com/analyst-comment/easd-2025-na-931-obese-patients/,https://ctv.veeva.com/study/phase-2-trials-of-na-931-to-study-subjects-who-are-obese-with-at-least-one-weight-related-comorbid-c',
  89,
  '2026-12-15',
  NULL
);

-- ============================================================
-- FAQs: NA-931 (3 questions)
-- ============================================================

-- FAQ 1: IGF-1R differentiation
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What makes NA-931 different from semaglutide, tirzepatide, and other GLP-1 drugs?',
  'NA-931 is the first obesity peptide in clinical development that targets four receptors: GLP-1R, GIPR, GCGR, and — uniquely — the IGF-1 receptor (IGF-1R). Semaglutide acts only at GLP-1R; tirzepatide adds GIPR; retatrutide and DA-1726 add GCGR to that dual mechanism. NA-931 adds IGF-1R on top of all three incretin/glucagon receptors. IGF-1 is the primary anabolic effector of growth hormone, responsible for skeletal muscle protein synthesis and cell growth. If the IGF-1R component is active at the doses studied, NA-931 could simultaneously drive fat loss via the incretin and glucagon arms while preserving or building lean muscle via IGF-1R — a body composition profile that GLP-1 drugs alone do not offer. The company reported no muscle loss in the Phase 2, consistent with this hypothesis, though the mechanistic contribution of IGF-1R agonism specifically has not yet been confirmed in peer-reviewed literature as of December 2026.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'na-931'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 2: Phase 2 results interpretation
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What did the NA-931 Phase 2 trial show, and how should those results be interpreted?',
  'The Phase 2 study (NCT06564753) enrolled 125 adults with obesity or overweight in a 13-week randomized, double-blind, placebo-controlled trial. The highest dose (150 mg daily oral) produced a maximum mean weight loss of 14.8% — 13.2 percentage points more than placebo (1.6%). Seventy-two percent of treated participants achieved ≥12% body weight reduction at 13 weeks, versus 2% on placebo. These are exceptional numbers for 13 weeks. For context, Phase 3 tirzepatide achieves about 20% weight loss but over 72 weeks; the 13-week comparison is therefore not apples-to-apples. The 72% responder rate for ≥12% loss at 13 weeks would be unprecedented for the GLP-1 class at similar timepoints and requires replication. Important caveats: results come from a conference presentation (EASD 2025), not a peer-reviewed journal publication; the sponsor-presented data have not undergone independent statistical review; and the sample size is small. A second NA-931 Phase 2 in combination with tirzepatide has been registered, which suggests the company has confidence in the compound''s safety profile but also implies it may be positioning as a combination therapy rather than a standalone.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'na-931'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 3: Development status and what comes next
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is the current development status of NA-931, and when might more data be available?',
  'As of December 2026, the Phase 2 monotherapy study (NCT06564753) is completed. Results have been presented at EASD 2025 but not yet published in a peer-reviewed journal. A separate Phase 2 combination study of NA-931 plus tirzepatide has been registered (ClinicalTrials.gov), reflecting Biomed Industries'' interest in evaluating both standalone and add-on strategies. The phase 2 completion and positive conference data would typically support an IND filing for a Phase 3 program within 1–2 years, though no Phase 3 timeline has been publicly announced. The peer-reviewed journal publication of the Phase 2 results — when it appears — will be the most informative data point for researchers: it will confirm the statistical analysis, detail the IGF-1R mechanism, and characterize the full adverse event profile. Watch for publication in a diabetes or obesity journal (Diabetes, Obesity and Metabolism; Lancet Diabetes & Endocrinology; New England Journal of Medicine) in 2026–2027.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'na-931'),
  (SELECT MAX(id) FROM FAQs);
