-- MinMaxMuscle D1 Inserts — 2026-12-13
-- Database: ffdc0a4e-5374-4a7c-bcae-1fb58188a774
-- Schema: actual column names confirmed from functions/peptides/[slug].js
-- Compound: NNC0130 (Novo Nordisk)
-- Discovery trigger: Phase 1 results published Molecular Metabolism November 2026
--   PubMed: https://pubmed.ncbi.nlm.nih.gov/42977258/
--   ScholarBro abstract: https://mail.scholarbro.com/p/470035-discovery-optimization-and-phase-1-evaluation-of-a-novel-orally-ava
-- Apply via: wrangler d1 execute ffdc0a4e-5374-4a7c-bcae-1fb58188a774 --file d1_pending/2026-12-13_nnc0130.sql
-- Or via Cloudflare Dashboard > D1 > ffdc0a4e-5374-4a7c-bcae-1fb58188a774 > Console
-- NOTE: Run AFTER all prior INSERT files (chronological order through 2026-12-09)

-- ============================================================
-- PEPTIDE: NNC0130
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'NNC0130',
  'nnc0130',
  'Metabolic & Weight Loss',
  'First-in-class orally available fatty-acylated dual GLP-1R/GIPR peptide agonist with cAMP-biased signaling; Phase 1 published Molecular Metabolism November 2026; subcutaneous shows 9–12% weight loss; Phase 2 development initiated',
  'NNC0130 is an investigational dual GLP-1 receptor (GLP-1R) and GIP receptor (GIPR) peptide agonist developed by Novo Nordisk, designed for both oral and subcutaneous administration. Its Phase 1 discovery and clinical evaluation were published in Molecular Metabolism in November 2026 (PubMed: 42977258), making it the first fatty-acylated unimolecular dual GLP-1R/GIPR peptide agonist to report peer-reviewed Phase 1 clinical data for the oral route.

Molecular Design and Mechanism: NNC0130 was identified through a systematic optimization campaign screening fatty-acylated unimolecular peptide dual agonists for potency and oral compatibility. The compound exhibits in vitro potency comparable to semaglutide at human GLP-1R and to tirzepatide at human GIPR, with a chemical structure compatible with semi-recombinant manufacturing — an important cost and scalability consideration relative to fully synthetic production. A key pharmacological distinction is NNC0130''s cAMP-biased GLP-1R signaling profile: it recruits less β-arrestin than native GLP-1, a property associated with enhanced insulin secretion relative to receptor internalization/desensitization. The human half-life of 76–89 hours supports once-daily oral administration or potentially once-weekly subcutaneous dosing in future development.

Phase 1 Clinical Results: NNC0130 completed Phase 1 trials in Austria and China (obesity) and Germany (type 2 diabetes). In a subcutaneous multiple ascending dose (MAD) study in participants with overweight or obesity, daily subcutaneous administration escalating from 0.3 to 3.0 mg per dose produced a placebo-corrected mean body weight loss of 9% after 12 weeks and 12% after 15 weeks. This subcutaneous efficacy signal is comparable in magnitude to published Phase 2 data for injectable semaglutide and positions NNC0130 as a clinically meaningful candidate for further development.

Oral Bioavailability Findings: Oral administration of NNC0130 produced more modest weight loss results, which the Phase 1 authors attributed to the fundamental challenge of low oral bioavailability of acylated peptides. This finding is clinically informative: the oral Phase 1 data for NNC0130 advance scientific understanding of the structural barriers to oral absorption for fatty-acylated peptide GLP-1/GIP dual agonists — a barrier that oral semaglutide (Rybelsus) partially overcomes for a GLP-1 monotherapy. The authors concluded that the substantial efficacy observed with subcutaneous administration motivated advancement into Phase 2 clinical development.

Clinical Context and Differentiation: NNC0130 enters Phase 2 as a GLP-1R/GIPR dual agonist that is mechanistically analogous to tirzepatide (Mounjaro/Zepbound), but as a novel Novo Nordisk compound with a distinct chemical scaffold, cAMP-biased GLP-1R signaling, and a confirmed oral administration route in Phase 1. Its development is separate from semaglutide (Ozempic/Wegovy/Rybelsus) — NNC0130 adds GIPR agonism to Novo''s GLP-1 platform in a single unimolecular peptide design rather than using an antibody conjugate or combination approach. The 76–89-hour human half-life represents a ~3–4× extension over native GLP-1 half-life and is consistent with weekly subcutaneous dosing if the oral program does not advance.

Research compounds discussed for educational purposes. Not FDA-approved for human use. Consult a healthcare provider before use.',
  'NNC 0130, NNC-0130, NNC 0519 0130',
  'Phase 2 Clinical',
  'Fatty-acylated unimolecular peptide; dual GLP-1R/GIPR agonist; cAMP-biased GLP-1R signaling (reduced β-arrestin recruitment vs native GLP-1); in vitro potency: semaglutide-matched at GLP-1R, tirzepatide-matched at GIPR; human half-life 76–89 hours (once-daily oral or once-weekly subcutaneous); oral and subcutaneous administration evaluated in Phase 1; semi-recombinant production compatible; developed by Novo Nordisk (Copenhagen, Denmark); Phase 1 completed Austria/China/Germany; Phase 2 initiated',
  'https://pubmed.ncbi.nlm.nih.gov/42977258/,https://mail.scholarbro.com/p/470035-discovery-optimization-and-phase-1-evaluation-of-a-novel-orally-ava,https://adisinsight.springer.com/drugs/800078394',
  88,
  '2026-12-13',
  NULL
);

-- ============================================================
-- FAQs: NNC0130 (3 questions)
-- ============================================================

-- FAQ 1: Differentiation from semaglutide/tirzepatide
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'How is NNC0130 different from semaglutide and tirzepatide if it targets the same receptors?',
  'NNC0130 and tirzepatide both target GLP-1R and GIPR, but they differ in molecular design and development approach. NNC0130 is a single unimolecular fatty-acylated peptide designed on a novel scaffold by Novo Nordisk — the same company as semaglutide, but NNC0130 adds GIPR agonism that semaglutide lacks. Its cAMP-biased GLP-1R signaling (reduced β-arrestin recruitment) is a pharmacological distinction not shared by tirzepatide or semaglutide, potentially reducing receptor desensitization over long-term use. Its 76–89-hour human half-life is intermediate between tirzepatide (5-day half-life) and native GLP-1 (minutes), and its compatibility with semi-recombinant manufacturing could allow more scalable and cost-effective production than fully synthetic peptide synthesis. The oral development program, though modest in Phase 1 efficacy, represents a scientific attempt to solve the same oral bioavailability problem that only semaglutide has partially cracked for GLP-1 agonists — now extended to a dual agonist.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'nnc0130'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 2: Phase 1 subcutaneous efficacy
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What did the NNC0130 Phase 1 trial show, and what does the 9–12% weight loss mean for its future?',
  'In a multiple ascending dose Phase 1 study in people with overweight or obesity, daily subcutaneous doses escalating from 0.3 to 3.0 mg produced 9% placebo-corrected mean body weight loss at 12 weeks and 12% at 15 weeks. These are Phase 1 results — a trial designed to evaluate safety and pharmacokinetics, not efficacy — but the weight loss magnitude is clinically meaningful and comparable to what early Phase 2 semaglutide data showed. The 12% at 15 weeks is not a steady-state plateau (the drug''s 76–89-hour half-life means that at daily dosing, full steady-state takes roughly 15 days), so efficacy at 24–36 weeks of treatment could be higher. The company advanced NNC0130 into Phase 2 clinical development based on this subcutaneous data — the standard threshold for a Phase 1 program to progress. The oral results, while modest, provide peer-reviewed documentation of the oral bioavailability challenge for acylated peptide dual agonists and may inform future formulation strategies.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'nnc0130'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 3: Oral vs subcutaneous distinction
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'Why did NNC0130 show modest oral efficacy but strong subcutaneous results, and does that matter?',
  'The disparity reflects a well-known challenge in peptide pharmacology: oral bioavailability of fatty-acylated peptides is very low because the GI tract rapidly degrades peptide bonds, and the fatty acyl chain (necessary for half-life extension via albumin binding) reduces intestinal membrane permeability. Semaglutide overcomes this partially with the SNAC absorption enhancer formulation, but only for a GLP-1 monotherapy at relatively high oral doses. NNC0130''s oral Phase 1 results extend this problem to a dual agonist scaffold — suggesting the oral bioavailability barrier scales with molecular complexity and acylation. The discovery matters because it narrows the design space for future oral dual agonist peptides. The practical implication for NNC0130 specifically is that the subcutaneous route is the primary development path; Phase 2 development initiated post-Phase 1 is for subcutaneous NNC0130. The oral program may continue as a formulation research track if Novo Nordisk pursues SNAC-like permeation enhancement strategies adapted for a dual agonist scaffold.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'nnc0130'),
  (SELECT MAX(id) FROM FAQs);
