-- MinMaxMuscle D1 Inserts — 2026-12-04
-- Database: ffdc0a4e-5374-4a7c-bcae-1fb58188a774
-- Schema: actual column names confirmed from functions/peptides/[slug].js
-- Compounds: PM-4907 (next-generation MC4R agonist — Flagship Pioneering / Pioneering Medicines, Phase 1 initiated December 3, 2026)
-- Discovery trigger: Pioneering Medicines (Flagship Pioneering unit) dosed the first participant in a Phase 1
--   clinical trial of PM-4907 on December 3, 2026. PM-4907 is a next-generation MC4R (melanocortin-4 receptor)
--   agonist with >400-fold selectivity for MC4R over MC1R, discovered via AI-enabled drug design. Subcutaneous
--   administration, Phase 1 SAD/MAD study (~90 participants). Mechanistically distinct from all GLP-1/GIP/amylin
--   entries: targets the MC4R pathway for common obesity (not genetic obesity only). Setmelanotide is already in
--   the database but only covers rare genetic MC4R-pathway deficiency conditions. PM-4907 targets common obesity
--   through highly selective MC4R agonism. Phase 1 trial just initiated — no published efficacy data yet.
-- Apply via: wrangler d1 execute ffdc0a4e-5374-4a7c-bcae-1fb58188a774 --file d1_pending/2026-12-04_inserts.sql
-- Or via Cloudflare Dashboard > D1 > ffdc0a4e-5374-4a7c-bcae-1fb58188a774 > Console
-- NOTE: Run AFTER all prior INSERT files in chronological order through 2026-12-02_inserts.sql

-- ============================================================
-- PEPTIDE: PM-4907
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'PM-4907',
  'pm-4907',
  'Metabolic & Weight Loss',
  'Next-generation MC4R (melanocortin-4 receptor) agonist for common obesity; subcutaneous administration; >400-fold selectivity for MC4R over MC1R (the skin-pigmentation receptor); Phase 1 first-in-human SAD/MAD clinical trial initiated December 3, 2026; discovered via AI-enabled drug design by Pioneering Medicines (Flagship Pioneering); no efficacy data yet',
  'PM-4907 is an investigational next-generation melanocortin-4 receptor (MC4R) agonist for obesity developed by Pioneering Medicines, a business unit of Flagship Pioneering — the biotech company that also founded Moderna. The first participant was dosed in a Phase 1 clinical trial on December 3, 2026, making PM-4907 one of the most recent peptide obesity candidates to enter human testing.

The Melanocortin-4 Receptor and Obesity: To understand why PM-4907 matters, it helps to understand the MC4R pathway. MC4R is a receptor expressed primarily in the hypothalamus — the brain region that regulates hunger, metabolism, and body weight. When MC4R is activated, it suppresses appetite and increases energy expenditure. When it is deficient or blocked, the result is severe obesity. MC4R mutations are the most common single-gene cause of human obesity — people with two loss-of-function MC4R copies typically develop severe early-onset obesity. Even people with one functional copy (heterozygotes) show increased body weight compared to those with two functional copies.

The melanocortin pathway''s central role in body weight regulation has been known for decades. The challenge has been translating it into a drug: earlier MC4R agonists caused hyperpigmentation (darkening of the skin) because they also activated MC1R — a melanocortin receptor expressed in melanocytes. This safety signal derailed multiple early programs.

Setmelanotide vs. PM-4907: The site already covers setmelanotide (Imcivree, RM-493), an FDA-approved MC4R agonist from Rhythm Pharmaceuticals. Setmelanotide has been a breakthrough therapy — but it is approved only for rare genetic obesity syndromes caused by POMC/PCSK1/LEPR deficiency, Bardet-Biedl syndrome, and acquired hypothalamic obesity. These are uncommon conditions; most people with obesity do not have a qualifying MC4R-pathway deficiency diagnosis. Setmelanotide also has limited MC4R selectivity (~21-fold over MC1R by one estimate), which still carries some hyperpigmentation risk.

PM-4907 targets a different and larger population: common obesity, not genetic obesity only. Its defining feature is a reported >400-fold selectivity for MC4R over MC1R — a more than 20× improvement over setmelanotide''s estimated selectivity. If this selectivity holds in humans, PM-4907 could potentially activate the MC4R appetite-suppression and energy-expenditure pathway without the skin-pigmentation effects that limited earlier MC4R programs.

AI-Enabled Drug Design: PM-4907 was discovered and optimized using an AI-enabled drug design process within Flagship Pioneering''s Pioneering Medicines platform. While the specific AI methods have not been publicly detailed, the company''s approach aligns with Flagship''s broader computational biology platform. This is consistent with a broader trend in 2026 of AI-designed molecules entering clinical trials — the first generation of AI-discovered drug candidates reaching humans.

Phase 1 Trial Design (December 3, 2026): The Phase 1 trial is a randomized, double-blind, placebo-controlled study of PM-4907 administered subcutaneously in adults with obesity. The trial has two parts: Part 1 is a Single Ascending Dose (SAD) study assessing safety and pharmacokinetics at escalating single doses. Part 2 is a Multiple Ascending Dose (MAD) study with once-weekly subcutaneous dosing, testing tolerability and pharmacodynamics over multiple weeks. Approximately 90 participants are expected. Primary endpoints are safety, tolerability, and pharmacokinetics. Exploratory pharmacodynamic assessments (including potential weight or appetite effects) are secondary. No efficacy data are available or expected for 12–18 months. The subcutaneous route of administration is consistent with PM-4907 being a peptide or peptide-like molecule (oral bioavailability of native MC4R-targeting peptides is very limited without modifications).

Significance: PM-4907 is notable because it brings the MC4R pathway — a genetically validated obesity mechanism — to common obesity for the first time in a modern, selective compound. If Phase 1 confirms safety and tolerability, it would progress to Phase 2 trials testing weight loss in a broad obesity population. The selectivity claim (>400-fold for MC4R/MC1R) is currently unverified by independent published assay data, as noted by the biotech press. The comparison to once-weekly Rhythm candidate RM-718 also shows that PM-4907 is not the only next-generation once-weekly MC4R program, and the competitive context will matter when efficacy data emerge.

PM-4907 is an investigational compound with no approved use, no published efficacy data, and no established safety profile. It is in Phase 1 — the earliest stage of human testing. This entry documents the initiation of its clinical program.

Research compounds discussed for educational purposes. Not FDA-approved for human use. Consult a healthcare provider before use.',
  'Flagship MC4R agonist, Pioneering Medicines PM-4907, AI-designed MC4R',
  'Phase 1 Clinical',
  'Structure not publicly disclosed; subcutaneous administration consistent with peptide or peptidomimetic; MC4R (melanocortin-4 receptor) agonist; reported >400-fold selectivity for MC4R over MC1R (selectivity claim as yet unverified by independent assay data); AI-discovered and optimized via Flagship Pioneering computational platform; once-weekly SAD/MAD Phase 1 dosing; comparator context: setmelanotide ~21-fold MC4R/MC1R selectivity by third-party estimate',
  'https://www.flagshippioneering.com/news/press-release/pioneering-medicines-a-flagship-pioneering-business-unit-initiates-first-in-human-trial-of-pm-4907-a-next-generation-mc4r-agonist-for-obesity (Flagship Pioneering press release, December 3 2026 — primary source),https://www.clinicaltrialsarena.com/news/first-patient-dosed-pioneering-medicines-pm-4907-trial/ (Clinical Trials Arena, December 4 2026 — first patient dosed coverage),https://endpoints.news/flagships-pioneering-medicines-enters-clinic-with-rhythm-like-obesity-drug/ (Endpoints News — competitive context with Rhythm setmelanotide/RM-718)',
  82,
  '2026-12-04',
  NULL
);

-- ============================================================
-- FAQs: PM-4907 (3 questions)
-- ============================================================

-- FAQ 1
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is PM-4907 and how does it differ from setmelanotide (Imcivree)?',
  'PM-4907 is a next-generation MC4R agonist from Pioneering Medicines that entered Phase 1 clinical trials in December 2026. Both PM-4907 and setmelanotide (Imcivree) target the melanocortin-4 receptor in the hypothalamus to suppress appetite and increase energy expenditure. The key differences are target population and receptor selectivity. Setmelanotide is FDA-approved only for specific rare genetic obesity syndromes — POMC/PCSK1/LEPR deficiency, Bardet-Biedl syndrome, and acquired hypothalamic obesity. PM-4907 is being developed for common obesity, the far broader population. On selectivity: setmelanotide has an estimated ~21-fold preference for MC4R over MC1R (the skin-pigmentation receptor); PM-4907 is reported to have >400-fold selectivity, which could reduce the hyperpigmentation risk that limited earlier MC4R drug programs. This selectivity claim has not been independently verified by published assay data as of December 2026. No efficacy data are available for PM-4907 yet — it has just entered Phase 1.'
);

-- FAQ 2
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'Why does MC4R selectivity over MC1R matter for obesity drug development?',
  'The melanocortin receptor family has five members (MC1R–MC5R). MC4R is the one expressed in hypothalamic neurons that regulates appetite and energy expenditure. MC1R is expressed in melanocytes — cells that produce skin and hair pigmentation — and activating it causes hyperpigmentation (skin darkening). Early MC4R agonist programs in the 2000s and 2010s failed or had limited commercial success partly because their compounds activated both MC4R and MC1R, causing unwanted skin pigmentation changes in trial participants. This was not a safety-threatening adverse event but it was an unacceptable cosmetic effect for a chronic-use obesity drug. By achieving high selectivity for MC4R over MC1R — PM-4907''s claim is >400-fold — the goal is to activate the appetite-suppression pathway while sparing the pigmentation pathway. Whether this selectivity translates to a clean clinical profile in humans remains to be seen; Phase 1 results will assess this directly.'
);

-- FAQ 3
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is the development status of PM-4907 and when will we know if it works?',
  'As of December 2026, PM-4907 has just dosed its first human participant in a Phase 1 clinical trial. Phase 1 trials are designed primarily to establish safety, tolerability, and pharmacokinetics — not to prove weight loss. The trial has two parts: a Single Ascending Dose study and a Multiple Ascending Dose study with once-weekly subcutaneous dosing in approximately 90 adults with obesity. No efficacy data are expected from Phase 1. If Phase 1 results are acceptable (safe, well-tolerated, adequate drug exposure), PM-4907 would progress to Phase 2 trials — randomized controlled trials testing actual weight loss outcomes, likely in 2028 or later. PM-4907 is not FDA-approved, is not available through any compounding pharmacy, and has no established safety or efficacy profile. It is an investigational compound in the earliest stage of human testing.'
);

-- ============================================================
-- Junction table: PM-4907 FAQs
-- ============================================================
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT p.id, f.id FROM Peptides p, FAQs f
WHERE p.slug = 'pm-4907'
AND f.question IN (
  'What is PM-4907 and how does it differ from setmelanotide (Imcivree)?',
  'Why does MC4R selectivity over MC1R matter for obesity drug development?',
  'What is the development status of PM-4907 and when will we know if it works?'
);
