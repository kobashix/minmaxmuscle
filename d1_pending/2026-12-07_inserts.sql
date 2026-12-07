-- MinMaxMuscle D1 Inserts — 2026-12-07
-- Database: $D1_DB_ID (see .env or Cloudflare Dashboard)
-- Schema: actual column names confirmed from functions/peptides/[slug].js
-- Compound: RM-718 (rank 86) — Rhythm Pharmaceuticals next-gen MC4R agonist,
--           Phase 2 preliminary signal in acquired hypothalamic obesity (n=7, -11.6% BMI at Week 16),
--           August 2026 press release; Phase 1 NCT06239116 ongoing since 2024
-- Discovery trigger:
--   RM-718 had been on the watchlist since mid-November 2026, flagged as "once-weekly MC4R agonist in
--   human testing." Prior searches failed to surface the August 4, 2026 Phase 2 preliminary readout.
--   Today's search retrieved the Phase 2 signal (Barchart / RTTNews August 4, 2026): -11.6% mean BMI
--   reduction at Week 16 in acquired hypothalamic obesity (n=7) — a small but positive signal in Phase 2
--   for a compound with solid preclinical data (ENDO 2024 poster; ZDF rat weight/food-intake suppression
--   p<0.05 at all arms and timepoints vs placebo). MC4R agonism is a FDA-validated obesity target
--   (setmelanotide approved 2020). RM-718 is designed as the next-generation weekly MC4R agonist with
--   improved MC1R sparing over prior programs.
-- Apply via: wrangler d1 execute $D1_DB_ID --file d1_pending/2026-12-07_inserts.sql
-- Or via Cloudflare Dashboard > D1 > Console
-- NOTE: Run AFTER all prior INSERT files in chronological order through 2026-12-06_inserts.sql

-- ============================================================
-- PEPTIDE: RM-718 (rank 86)
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'RM-718',
  'rm-718',
  'Metabolic & Weight Loss',
  'Next-generation MC4R agonist peptide for acquired hypothalamic obesity — once-weekly dosing, MC1R-sparing design; Phase 2 preliminary signal (-11.6% BMI at Week 16); Rhythm Pharmaceuticals',
  'RM-718 is an investigational once-weekly subcutaneous peptide developed by Rhythm Pharmaceuticals as the next-generation melanocortin-4 receptor (MC4R) agonist, following their approved MC4R agonist setmelanotide (Imcivree, RM-493). While setmelanotide targets rare genetic MC4R-pathway deficiency syndromes (Bardet-Biedl, POMC, PCSK1), RM-718 was designed for a broader indication: acquired hypothalamic obesity (HO), a severe obesity condition caused by structural damage to the hypothalamus from tumors (most commonly craniopharyngioma), radiation, surgery, or trauma. Patients with acquired HO have an MC4R pathway that is structurally intact but functionally impaired downstream, making MC4R agonism a rational therapeutic strategy. RM-718 is designed with selective MC4R agonism with high sparing of the MC1R (melanocortin-1 receptor), which is associated with the hyperpigmentation side effects that limited earlier MC4R programs including older versions of setmelanotide. Preclinical data presented at ENDO 2024 (Zucker obese rat model) demonstrated that all treatment arms and time points significantly reduced body weight and food intake versus placebo (p<0.05), supporting dose-dependent efficacy across a range of doses and dosing frequencies. The Phase 1 clinical study (NCT06239116) enrolled healthy adults with obesity in Part A (single ascending dose) and Part B (multiple ascending dose), and patients with acquired hypothalamic obesity in Part C (multiple ascending doses). The trial was initiated in 2024. Preliminary Phase 2 data for RM-718 in acquired hypothalamic obesity were reported by Rhythm on August 4, 2026: -11.6% mean BMI reduction from baseline at Week 16 in 7 patients. For context, Rhythm''s REDEFINE Phase 3 program in Bardet-Biedl syndrome found setmelanotide produced -10.1% mean BMI reduction at 16 weeks (n=64 across Phase 2 and 3). The magnitude of the RM-718 signal is comparable to setmelanotide, in a structurally impaired hypothalamic obesity population that has historically been highly refractory to treatment. The comparison is exploratory given the small Phase 2 sample size (n=7). Rhythm describes the result as a "positive efficacy signal" warranting continued Phase 2 development. RM-718 has not been approved by any regulatory authority and remains investigational.',
  'RM718, Rhythm-718, next-gen setmelanotide, next-gen MC4R agonist, Rhythm MC4R, acquired HO peptide',
  'Phase 2 Clinical',
  'Once-weekly subcutaneous peptide; MC4R agonist with MC1R-sparing design; next-generation of setmelanotide (RM-493); developed by Rhythm Pharmaceuticals (Boston, MA); Phase 1 NCT06239116 (SAD/MAD in healthy adults + HO patients, 96–150 participants across parts); Phase 2 preliminary in acquired hypothalamic obesity (n=7): -11.6% mean BMI at Week 16 (August 4, 2026); intended indication: acquired hypothalamic obesity (non-genetic, structural hypothalamic damage)',
  'https://www.barchart.com/story/news/3631335/rhythm-pharmaceuticals-announces-preliminary-data-from-phase-2-trial-that-showed-rm-718-demonstrated-positive-efficacy-signal-in-acquired-hypothalamic-obesity,https://www.rttnews.com/3675270/rhythm-pharmaceuticals-reports-positive-signal-for-rm-718-in-rare-obesity-disorder.aspx,https://centerwatch.com/clinical-trials/listings/NCT06239116/a-study-of-rm-718-in-healthy-subjects-and-in-patients-with-ho,https://hcp.rhythmtx.com/wp-content/uploads/sites/2/2024/08/3158_ENDO24_718_Phase1_StudyDesign_Final.pdf,https://rhythmtx.com/wp-content/uploads/2024/06/3159-ENDO-2024-718-Preclinical-Rapid-Fire-Presentation_Final.pdf,https://www.bioworld.com/articles/703484-rhythm-pharmaceuticals-advances-next-generation-mc4r-agonist-toward-clinic-for-hypothalamic-obesity',
  86,
  '2026-12-07',
  NULL
);

-- FAQ 1: RM-718 vs setmelanotide
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'How is RM-718 different from setmelanotide (Imcivree), and why does Rhythm need a next-generation compound?',
  'Setmelanotide (Imcivree, RM-493) is an FDA-approved MC4R agonist for rare genetic obesity syndromes caused by deficiencies in the MC4R pathway itself — specifically Bardet-Biedl syndrome, POMC deficiency, PCSK1 deficiency, and acquired hypothalamic obesity due to genetic variants. It treats conditions where the brain''s melanocortin signaling machinery is broken by genetic mutation. RM-718 targets acquired hypothalamic obesity — a different condition where the hypothalamus is physically damaged (by craniopharyngioma tumors, surgery, radiation, or trauma), disrupting downstream MC4R signaling without a genetic mutation. This is a larger patient population than the rare genetic subgroup. Additionally, RM-718 is designed for once-weekly dosing versus daily dosing with setmelanotide, potentially improving adherence. The key design advancement is improved MC1R sparing, which Rhythm believes will reduce the hyperpigmentation (darkening of skin, nevi, new moles) seen with setmelanotide and earlier MC4R programs. Rhythm has not disclosed the structural modifications that confer MC1R sparing, but the effect was demonstrated in preclinical selectivity assays. RM-718 is not intended to replace setmelanotide; it expands into the acquired HO indication and the weekly dosing format.'
);
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'rm-718'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 2: Phase 2 data interpretation
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What does the Phase 2 preliminary data for RM-718 actually show, and what are the caveats?',
  'Rhythm reported Phase 2 preliminary data on August 4, 2026: in 7 patients with acquired hypothalamic obesity, RM-718 produced a -11.6% mean BMI reduction from baseline at Week 16. Rhythm framed this as a "positive efficacy signal," noting it is comparable to setmelanotide''s -10.1% mean BMI reduction at 16 weeks in Bardet-Biedl syndrome (n=64 across Phase 2 and 3). The result suggests RM-718 can activate the MC4R pathway even in structurally compromised hypothalamic circuits, which is mechanistically meaningful for the acquired HO indication. Critical caveats: (1) n=7 is extremely small for a Phase 2 interim readout; with this few patients, individual variation can dominate the mean, and confidence intervals are wide. (2) No placebo arm or comparator data for the same 7-patient cohort was disclosed. (3) BMI reduction at 16 weeks is a secondary-level surrogate endpoint; the gold-standard endpoint in obesity trials is percent body weight change at 52+ weeks. (4) Rhythm described the data as "preliminary," meaning the full Phase 2 dataset with more patients and longer follow-up is still being collected. Despite these caveats, the signal is directionally positive in a patient population with no approved treatments specifically for the acquired HO indication, and it supports Phase 2 continuation.'
);
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'rm-718'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 3: MC4R pathway and acquired hypothalamic obesity
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is acquired hypothalamic obesity and why is the MC4R pathway a treatment target?',
  'Acquired hypothalamic obesity (HO) develops when the hypothalamus is physically damaged — most commonly by craniopharyngioma (a rare brain tumor near the pituitary) and its treatment (surgery, radiation), but also by other tumors, traumatic brain injury, or inflammatory disease. The hypothalamus is the brain''s master metabolic regulator, and damage disrupts the melanocortin-4 receptor (MC4R) pathway that normally integrates satiety signals from leptin, insulin, and proopiomelanocortin (POMC) neurons to regulate energy balance. With the pathway impaired, patients develop severe, treatment-refractory obesity — often gaining 30–50+ kg within months of hypothalamic injury — accompanied by hyperphagia (uncontrollable hunger), reduced energy expenditure, and metabolic dysregulation. Standard obesity drugs (orlistat, GLP-1 agonists) have limited efficacy in this population because the downstream hypothalamic circuitry is structurally compromised. MC4R agonists like setmelanotide and RM-718 bypass the damaged upstream pathway by directly activating the MC4R receptor, restoring downstream energy-balance signaling. This is why both setmelanotide (for genetic MC4R-pathway deficiencies) and RM-718 (targeting the broader acquired HO population) are mechanistically rational for this condition. Acquired HO affects an estimated 50,000–100,000 people in the United States, primarily pediatric survivors of craniopharyngioma — a population with high medical need and no approved pharmacotherapy specific to their condition.'
);
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'rm-718'),
  (SELECT MAX(id) FROM FAQs);
