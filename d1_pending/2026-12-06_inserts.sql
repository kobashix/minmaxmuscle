-- MinMaxMuscle D1 Inserts — 2026-12-06
-- Database: ffdc0a4e-5374-4a7c-bcae-1fb58188a774
-- Schema: actual column names confirmed from functions/peptides/[slug].js
-- Compounds: ASC36_37i FDC (rank 84) — Ascletis quadruple agonist (amylin R, GLP-1R, GIPR, GCGR), Phase 1 initiated Dec 2 2026
--            UBT251 (rank 85) — United Biotechnology/Novo Nordisk triple GLP-1/GIP/glucagon agonist, Phase 2 Cell Metabolism pub Feb 2026
-- Discovery trigger:
--   ASC36_37i FDC: Ascletis PR Newswire December 2, 2026 — FDA IND clearance received; first patient dosed in
--     U.S. Phase 1 SAD/MAD study. Distinct from ASC37i (triple agonist, rank 65, in DB from Nov 23) and
--     ASC36 (oral amylin agonist, rank 79, in DB from Dec 1). The FDC combines both molecules into a single
--     subcutaneous injection enabling once-monthly to once-quarterly dosing — a genuinely novel quadruple
--     mechanism not represented by any other DB entry.
--   UBT251: Triple GLP-1/GIP/glucagon agonist developed by United Biotechnology, global rights at Novo Nordisk.
--     Phase 2 China trial (n=205) published in Cell Metabolism (Feb 2026): up to 19.7% weight loss at 24 weeks.
--     Not found in any prior discovery log — first evaluation today.
-- Apply via: wrangler d1 execute ffdc0a4e-5374-4a7c-bcae-1fb58188a774 --file d1_pending/2026-12-06_inserts.sql
-- Or via Cloudflare Dashboard > D1 > ffdc0a4e-5374-4a7c-bcae-1fb58188a774 > Console
-- NOTE: Run AFTER all prior INSERT files in chronological order through 2026-12-05_inserts.sql

-- ============================================================
-- PEPTIDE 1: ASC36_37i FDC (rank 84)
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'ASC36_37i FDC',
  'asc36-37i-fdc',
  'Metabolic & Weight Loss',
  'Quadruple peptide agonist (amylin R + GLP-1R + GIPR + GCGR) for obesity — first Phase 1 compound combining amylin receptor and triple incretin/glucagon agonism with once-monthly to once-quarterly dosing potential',
  'ASC36_37i FDC is a subcutaneous injectable fixed-dose combination of two Ascletis Pharma peptide compounds: ASC36 (an amylin receptor [AMYR] agonist) and ASC37 (a GLP-1 receptor/GIP receptor/glucagon receptor [GLP-1R/GIPR/GCGR] triple peptide agonist). The FDC simultaneously activates four distinct metabolic and satiety receptors — amylin R, GLP-1R, GIPR, and GCGR — making it the only Phase 1 compound to target this complete quadruple receptor profile. Each receptor contributes a mechanistically distinct pathway: GLP-1R slows gastric emptying and reduces appetite via hypothalamic circuits; GIPR augments incretin-driven insulin secretion and potentiates GLP-1R effects; GCGR drives hepatic fat oxidation, thermogenesis, and fatty acid oxidation; and the amylin receptor modulates brainstem satiety circuits and suppresses glucagon, an additive satiety mechanism separate from incretin pathways (demonstrated by amycretin and cagrilintide to extend weight loss beyond pure GLP-1 agonism). The SALD (Self-Assembling Lipid Depot) + ULAP (Ultra-Long-Acting Peptide) platform, applied to both ASC36 and ASC37, forms an in situ subcutaneous depot releasing peptide over weeks, extending the effective half-life to enable once-monthly or potentially once-quarterly injections. Non-human primate pharmacokinetics showed ASC36 and ASC37 half-lives of approximately 25 and 17 days respectively, supporting monthly subcutaneous dosing. In head-to-head diet-induced obese (DIO) rat studies, ASC36_37i FDC demonstrated approximately 69% greater body weight reduction than ASC37 monotherapy alone and approximately 192% greater reduction than ASC36 monotherapy alone, suggesting substantial combinatorial efficacy beyond either component. The U.S. Phase 1 SAD/MAD study was initiated on December 2, 2026 after FDA IND clearance, enrolling adults with obesity (BMI 30+) or overweight (BMI 27-29.9 with comorbidity) to evaluate safety, tolerability, pharmacokinetics, and pharmacodynamics. No human efficacy data are available yet. A parallel oral program, ASC36_37o FDC (oral tablet formulation of the same quadruple combination), had an IND submitted to the FDA in November 2026 and is pending 30-day FDA review. ASC36_37i FDC is classified as a biologic (macromolecule peptide), placing it on the BLA regulatory pathway with 12-year data exclusivity.',
  'Quadruple agonist, amylin/GLP-1/GIP/glucagon combination, ASC36+ASC37 FDC, quad agonist, four-receptor agonist',
  'Phase 1 Clinical',
  'Subcutaneous injectable fixed-dose combination of ASC36 (amylin receptor peptide agonist, SALD/ULAP formulation) and ASC37 (GLP-1R/GIPR/GCGR triple peptide agonist, SALD/ULAP formulation); quadruple receptor profile: amylin R + GLP-1R + GIPR + GCGR; NHP half-lives approximately 25 days (ASC36) and 17 days (ASC37); once-monthly to once-quarterly dosing potential; BLA (biologic) regulatory pathway; developed by Ascletis Pharma (Hong Kong/Hangzhou); Phase 1 initiated December 2, 2026 (US)',
  'https://www.prnewswire.com/news-releases/ascletis-announces-initiation-of-u-s-phase-i-study-of-asc36-37i-fdc-a-potentially-first-in-class-once-monthly-to-once-quarterly-quadruple-peptide-agonist-targeting-amylin-receptor-glp-1r-gipr-and-gcgr-for-the-treatment-of-obesity-302954993.html,https://en.prnasia.com/releases/apac/ascletis-announces-initiation-of-u-s-phase-i-study-of-asc36-37i-fdc-a-potentially-first-in-class-once-monthly-to-once-quarterly-quadruple-peptide-agonist-targeting-amylin-receptor-glp-1r-gipr-and-gcgr-for-the-treatment-of-obesity-558939.shtml,https://www.beckershospitalreview.com/glp-1s/ascletis-starts-us-phase-1-trial-of-obesity-injection-that-targets-4-receptors/,https://pharmashots.com/38389/ascletis-asc36-37i-fdc-us-p-i-obesity,https://finscans.com/news/2026/12/02/ascletis-pharma-initiates-us-phase-i-obesity-trial-for',
  84,
  '2026-12-06',
  NULL
);

-- FAQ 1: ASC36_37i FDC vs tirzepatide and retatrutide
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What makes ASC36_37i FDC different from tirzepatide and retatrutide?',
  'Tirzepatide targets two receptors (GLP-1R and GIPR) and produced approximately 21% mean weight loss in Phase 3 trials (SURMOUNT-1). Retatrutide adds a third receptor — the glucagon receptor — achieving up to 28.3% mean weight loss in Phase 3 (TRIUMPH-1). ASC36_37i FDC adds a fourth: the amylin receptor, which modulates brainstem satiety circuits separately from the GLP-1/GIP/glucagon hypothalamic and peripheral pathways. Activating all four receptors simultaneously creates four complementary mechanisms of action. Preclinical data in DIO rats showed approximately 69% greater weight reduction than the triple agonist component alone. Beyond receptor breadth, the SALD/ULAP formulation platform extends the dosing interval to potentially once-monthly or once-quarterly injections — compared to weekly for tirzepatide, retatrutide, and semaglutide. These advantages are unproven in humans; the ongoing Phase 1 is measuring safety and pharmacokinetics, not weight loss efficacy.'
);
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'asc36-37i-fdc'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 2: Preclinical data
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What do the preclinical data show for ASC36_37i FDC?',
  'In head-to-head studies in diet-induced obese (DIO) rats, the ASC36_37i FDC combination demonstrated approximately 69% greater body weight reduction compared to ASC37 monotherapy (the triple GLP-1R/GIPR/GCGR agonist component alone) and approximately 192% greater reduction compared to ASC36 monotherapy (the amylin receptor agonist component alone). This suggests substantial synergistic or additive efficacy when all four receptors are targeted simultaneously. In non-human primate (NHP) pharmacokinetic studies, ASC36 and ASC37 showed half-lives of approximately 25 and 17 days respectively, supporting once-monthly subcutaneous dosing. These are company-reported preclinical results from Ascletis; independent peer-reviewed publication of the full dataset is pending as of December 2026. All preclinical findings require validation in human Phase 1 and Phase 2 trials before conclusions about human efficacy can be drawn.'
);
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'asc36-37i-fdc'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 3: Timeline for human data
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'When will we have human efficacy data for ASC36_37i FDC?',
  'The U.S. Phase 1 trial initiated December 2, 2026 is a SAD/MAD (single and multiple ascending dose) safety study. Its primary endpoints are safety, tolerability, pharmacokinetics, and pharmacodynamics — not weight loss efficacy. If Phase 1 completes without unexpected safety signals (typically 12 to 18 months), Ascletis would proceed to a Phase 2 dose-ranging trial designed to assess weight loss in a larger cohort. A rough estimate for first Phase 2 efficacy readout would be late 2028 to 2029. The companion oral program (ASC36_37o FDC, IND submitted to FDA November 2026, pending clearance) is on a parallel development track. Because this is a biologic on the BLA pathway, full approval would require Phase 3 data, placing potential approval beyond 2030 at earliest under an accelerated timeline.'
);
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'asc36-37i-fdc'),
  (SELECT MAX(id) FROM FAQs);


-- ============================================================
-- PEPTIDE 2: UBT251 (rank 85)
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'UBT251',
  'ubt251',
  'Metabolic & Weight Loss',
  'Triple GLP-1/GIP/glucagon receptor agonist for obesity — 19.7% weight loss at 24 weeks in Phase 2 (Cell Metabolism 2026); Novo Nordisk global development; competing with retatrutide in next-generation triple agonist class',
  'UBT251 is an investigational once-weekly subcutaneous injectable peptide that simultaneously activates three metabolic receptors: the GLP-1 receptor (GLP-1R), the glucose-dependent insulinotropic polypeptide receptor (GIPR), and the glucagon receptor (GCGR). It belongs to the same triple agonist pharmacological class as retatrutide (Eli Lilly) but is a structurally independent molecule developed by United Biotechnology (a subsidiary of United Laboratories International Holdings, Hong Kong/China). Novo Nordisk has licensed global development and commercialization rights outside Greater China, adding UBT251 to their pipeline alongside cagrilintide (amylin analog), amycretin (GLP-1/amylin unimolecular), and semaglutide. The receptor mechanism parallels other triple agonists: GLP-1R provides appetite suppression and gastric emptying delay; GIPR augments incretin-driven insulin secretion and potentiates GLP-1R effects; GCGR adds thermogenesis (brown adipose tissue activation), hepatic fat oxidation, and elevated resting energy expenditure — a third weight-loss mechanism independent of reduced caloric intake. The China Phase 2 obesity trial (randomized, double-blind, placebo-controlled, multicenter, n=205 adults with overweight or obesity) reported topline results in February 2026 and published full data in Cell Metabolism: the 6 mg once-weekly dose produced 19.7% mean body weight reduction at 24 weeks vs 2.0% with placebo; the 4 mg dose 15.4%; and the 2 mg dose 11.3%. Broad improvements in cardiometabolic risk factors were also reported. A parallel Phase 2 in type 2 diabetes (Cell Metabolism, March 2026) found HbA1c reduction of up to 2.16% and body weight reduction of up to 9.8% at 24 weeks. Novo Nordisk initiated a global Phase 1b/2a trial (NCT07395687, approximately 330 participants, up to 28 weeks) evaluating safety, tolerability, PK and PD of different UBT251 doses in non-Chinese populations; topline data are expected in 2027. A Chinese Phase 3 obesity trial (NCT07648225) began enrollment in September 2026. UBT251 has not yet been evaluated in a Phase 2 or Phase 3 trial outside China; global efficacy and safety data remain pending.',
  'Triple G agonist, GLP-1/GIP/glucagon triple agonist, Novo-partnered triple agonist, United Biotechnology triple agonist',
  'Phase 2 Clinical',
  'Once-weekly subcutaneous injectable peptide; GLP-1R/GIPR/GCGR triple receptor agonist; molecular weight and sequence not publicly disclosed; developed by United Biotechnology (United Laboratories); global rights held by Novo Nordisk outside Greater China; Phase 2 (China): 6 mg once-weekly dose, 19.7% mean weight loss at 24 weeks (n=205); Cell Metabolism publications February and March 2026; global Phase 1b/2a (NCT07395687) active',
  'https://www.cell.com/cell-metabolism/fulltext/S1550-4131(26)00434-1,https://www.cell.com/cell-metabolism/fulltext/S1550-4131(26)00447-X,https://www.globenewswire.com/news-release/2026/02/24/3243205/0/en/Novo-Nordisk-Triple-agonist-UBT251-delivers-up-to-19-7-mean-weight-loss-after-24-weeks-in-phase-2-trial-in-China.html,https://www.hcplive.com/view/ubt251-a-triple-agonist-delivers-up-to-19-7-mean-weight-loss-in-phase-2-trial,https://www.clinicaltrialsarena.com/news/novo-nordisk-partnered-drug-shows-19-7-weight-loss-in-phase-ii-trial/,https://clinicaltrials.gov/study/NCT07177469',
  85,
  '2026-12-06',
  NULL
);

-- FAQ 1: UBT251 vs other triple agonists
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'How does UBT251''s weight loss compare to retatrutide and other triple agonists?',
  'In the China Phase 2 trial published in Cell Metabolism (February 2026), UBT251 at 6 mg once weekly produced 19.7% mean body weight reduction at 24 weeks (versus 2.0% placebo). Retatrutide''s Phase 3 results (TRIUMPH-1, Lilly) reported up to 28.3% mean weight loss — a higher magnitude, but over 80 weeks in Phase 3 rather than 24 weeks in Phase 2, making direct comparison misleading. At comparable 24-week Phase 2 timepoints, UBT251''s efficacy appears consistent with or slightly ahead of tirzepatide and semaglutide''s Phase 2 data, though different trial designs and populations prevent direct comparison. The global Phase 1b/2a trial (Novo Nordisk, approximately 330 participants, NCT07395687) will establish UBT251''s dose range and safety profile outside China, with topline data expected 2027. A direct head-to-head trial between UBT251 and retatrutide has not been announced. UBT251 and retatrutide are independent molecules in the same pharmacological class, potentially differentiated by dosing regimen, side-effect profiles, and manufacturing scalability — which will determine competitive differentiation once more data are available.'
);
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'ubt251'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 2: Novo Nordisk partnership
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'Who developed UBT251 and what is Novo Nordisk''s role?',
  'UBT251 was invented and developed through Phase 2 by United Biotechnology, a research subsidiary of United Laboratories International Holdings (Hong Kong). Novo Nordisk licensed global development and commercialization rights outside Greater China, integrating UBT251 into their pipeline alongside cagrilintide, amycretin, and semaglutide. This is Novo Nordisk''s first major in-licensed triple agonist, representing a hedge against Lilly''s retatrutide and a way to establish a triple agonist position without internal discovery costs. The global Phase 1b/2a trial is sponsored by Novo Nordisk. If the global program succeeds through Phase 3, UBT251 would compete head-to-head with retatrutide in the triple agonist market segment. Novo Nordisk has framed the glucagon receptor addition as the key differentiator allowing the triple agonist class to achieve greater weight loss than their existing GLP-1 mono-agonist semaglutide and GLP-1/amylin combination amycretin.'
);
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'ubt251'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 3: Glucagon receptor mechanism
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'How does the glucagon receptor component in UBT251 add to weight loss beyond GLP-1 agonism?',
  'GLP-1 mono-agonists like semaglutide reduce body weight primarily by suppressing appetite and slowing gastric emptying — they cut calories in. The glucagon receptor (GCGR) mechanism adds an energy-out component through two distinct pathways. First, hepatic fat oxidation: GCGR agonism increases hepatic fatty acid beta-oxidation and reduces liver fat (a mechanistic differentiator for MASH), driven by glucagon''s classical role in hepatic glucose and lipid metabolism. Second, thermogenesis: GCGR activation increases brown adipose tissue (BAT) activity and resting metabolic rate — the body burns more calories at rest, independent of dietary intake. Together, these increase total energy expenditure without relying on appetite suppression alone. Preclinical and early clinical data suggest the glucagon component can produce faster onset of weight loss and greater magnitude than GLP-1 alone, while the GIP component improves GLP-1 tolerability and further augments incretin effects. The tradeoff is potential GCGR-mediated side effects (hepatic glucose output, slight heart rate increase), which dose optimization during Phase 1/2 aims to minimize within the therapeutic window.'
);
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'ubt251'),
  (SELECT MAX(id) FROM FAQs);
