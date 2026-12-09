-- MinMaxMuscle D1 Inserts — 2026-12-09
-- Database: ffdc0a4e-5374-4a7c-bcae-1fb58188a774
-- Schema: actual column names confirmed from functions/peptides/[slug].js
-- Compound: MBX 4291 (MBX Biosciences)
-- Discovery trigger: Phase 1 12-week MAD topline data released December 9, 2026
--   GlobeNewsWire: https://www.globenewswire.com/news-release/2026/12/09/3418083/0/en/mbx-biosciences-reports-positive-topline-12-week-results-from-ongoing-phase-1-trial-of-mbx-4291-in-adults-with-obesity-supporting-potential-for-once-monthly-dosing.html
-- Apply via: wrangler d1 execute ffdc0a4e-5374-4a7c-bcae-1fb58188a774 --file d1_pending/2026-12-09_mbx-4291.sql
-- Or via Cloudflare Dashboard > D1 > ffdc0a4e-5374-4a7c-bcae-1fb58188a774 > Console
-- NOTE: Run AFTER all prior INSERT files (chronological order through 2026-12-08)

-- ============================================================
-- PEPTIDE: MBX 4291
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'MBX 4291',
  'mbx-4291',
  'Metabolic & Weight Loss',
  'Once-monthly GLP-1/GIP receptor co-agonist peptide prodrug for obesity; Phase 1 topline 12-week data (December 9, 2026): up to 10.6% mean weight loss, no SAEs, no GI discontinuations; true once-monthly dosing via 26–28-day half-life',
  'MBX 4291 is an investigational GLP-1/GIP receptor co-agonist peptide prodrug developed by MBX Biosciences on its PEP (Peptide Engineering Platform) technology. Its defining pharmacological innovation is a 26–28-day human half-life — confirmed in Phase 1 pharmacokinetic data — that enables true once-monthly subcutaneous dosing as early as Month 2 of treatment. This positions MBX 4291 as a next-generation obesity peptide targeting the monthly dosing convenience gap, in a category currently occupied by weekly injectables (semaglutide, tirzepatide) and an emerging wave of monthly analogs (MET-233i/amylin, ASC37i/triple agonist).

Prodrug Mechanism: Unlike conventional GLP-1/GIP agonists where the injected molecule is immediately pharmacologically active, MBX 4291 is a prodrug. The injected peptide is in an inactive conformation and gradually releases the active dual GLP-1/GIP agonist through a controlled chemical cyclization reaction — not enzymatic cleavage — combined with a fatty acid chain that slows systemic clearance. This two-layer slow-release architecture is the basis for the exceptionally long half-life and distinguishes it structurally from semaglutide (single fatty acid conjugation, weekly dosing) and tirzepatide (dual agonist, weekly dosing). The prodrug approach is intended to reduce peak plasma concentration spikes, which the company credits for the observed gastrointestinal tolerability advantage: no vomiting-related discontinuations in Phase 1, and only one participant reported vomiting.

GLP-1/GIP Receptor Pharmacology: GLP-1 (glucagon-like peptide-1) receptor agonism drives satiety signaling via hypothalamic and brainstem neural circuits, suppresses glucagon secretion, and slows gastric emptying. GIP (glucose-dependent insulinotropic polypeptide) receptor agonism augments glucose-stimulated insulin secretion and may enhance adipocyte lipid utilization. The combined GLP-1/GIP agonism of MBX 4291 is pharmacologically analogous to tirzepatide, which showed 20–22% weight loss in Phase 3 at the highest dose — substantially above semaglutide''s 15%. MBX 4291 targets this dual-agonist efficacy profile with the added differentiation of monthly dosing. Preclinical comparison data reported by MBX showed a similar activity profile and body weight loss to tirzepatide in mice, with longer duration of action for the active component.

Phase 1 Clinical Results (Released December 9, 2026 — MAD Part C, 12-Week Topline): The Phase 1 multiple ascending dose (MAD) Part C study enrolled 54 participants with obesity: 41 received MBX 4291 and 13 received placebo. The 12-week treatment period used a rapid titration regimen starting at 15 mg once-weekly for 4 weeks, then transitioning to once-monthly maintenance dosing from Month 2 onward. Key results:
• Up to 10.6% mean weight loss at 12 weeks at the highest dose (180 mg monthly)
• Placebo-adjusted weight loss: approximately 10.3% (placebo group averaged ~0.3% weight loss)
• No serious adverse events (SAEs) reported across all cohorts
• No discontinuations due to nausea, vomiting, diarrhea, or constipation
• Only one participant reported vomiting (single event)
• T½Cmax of 26–28 days confirmed across dose groups, supporting once-monthly maintenance dosing
• Rapid titration from weekly to monthly was achieved by Month 2 of the 12-week study
MBX noted that the tolerability profile compares favorably to weekly GLP-1 agonists, where nausea-related discontinuation rates of 5–8% are common in clinical trials.

Clinical Context and Next Steps: MBX Biosciences has announced plans for a Phase 2b trial of MBX 4291, expected to initiate in the second half of 2027. This would be a randomized placebo-controlled efficacy study targeting greater sample size and longer treatment duration to establish the maximum achievable weight loss at steady-state monthly dosing. The 10.6% weight loss observed at 12 weeks in Phase 1 represents an early-treatment window (not steady-state), and the company has suggested that steady-state efficacy over a full year of monthly dosing — consistent with the PK half-life — could achieve substantially higher weight loss.

Competitive Landscape: Among GLP-1 or dual agonist-based monthly obesity peptide candidates, MBX 4291 is notable as the furthest-advanced publicly disclosed peptide prodrug with a confirmed clinical tolerability advantage story. Competitors in the monthly obesity peptide space include ASC37i (triple GLP-1/GIP/glucagon agonist, Phase 1, Ascletis), MET-233i (amylin analog + berobenatide combination, Phase 2b SOLIS-1, Pfizer), and oral small-molecule GLP-1 agonists targeting monthly equivalence. No monthly GLP-1/GIP peptide agonist has yet reached Phase 3.

Research compounds discussed for educational purposes. Not FDA-approved for human use. Consult a healthcare provider before use.',
  'MBX4291, MBX-4291, long-acting GLP-1/GIP prodrug',
  'Phase 1 Clinical',
  'Peptide prodrug; GLP-1/GIP receptor co-agonist; controlled chemical cyclization prodrug mechanism; fatty acid conjugate for extended half-life; T½ 26–28 days (once-monthly dosing); subcutaneous injection; developed by MBX Biosciences (South San Francisco); PEP platform; molecular weight not publicly disclosed; amino acid sequence not publicly disclosed',
  'https://www.globenewswire.com/news-release/2026/12/09/3418083/0/en/mbx-biosciences-reports-positive-topline-12-week-results-from-ongoing-phase-1-trial-of-mbx-4291-in-adults-with-obesity-supporting-potential-for-once-monthly-dosing.html,https://www.biospace.com/press-releases/mbx-biosciences-reports-positive-topline-12-week-results-from-ongoing-phase-1-trial-of-mbx-4291-in-adults-with-obesity-supporting-potential-for-once-monthly-dosing,https://investors.mbxbio.com/news-releases/news-release-details/mbx-biosciences-announces-ind-submission-mbx-4291-its-long,https://www.stocktitan.net/news/MBX/mbx-biosciences-reports-positive-topline-12-week-results-from-h02ob5ph19zz.html',
  87,
  '2026-12-09',
  NULL
);

-- ============================================================
-- FAQs: MBX 4291 (3 questions)
-- ============================================================

-- FAQ 1
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What makes MBX 4291 different from semaglutide and tirzepatide?',
  'MBX 4291 differs in two fundamental ways. First, it is a peptide prodrug: the injected molecule is chemically inactive and releases the active GLP-1/GIP agonist through a gradual cyclization reaction, not through enzymatic processing. This slow-release architecture produces a 26–28-day half-life — enabling true once-monthly dosing vs. weekly injections for semaglutide (Ozempic/Wegovy) and tirzepatide (Mounjaro/Zepbound). Second, the prodrug mechanism is credited with the tolerability advantage seen in Phase 1: no GI-related discontinuations and only one participant reporting any vomiting, suggesting that avoiding peak plasma concentration spikes reduces the nausea burden common with weekly GLP-1 agonists. For patients, the practical implication is 12 injections per year instead of 52.'
);

-- FAQ 2
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What did the Phase 1 trial of MBX 4291 show?',
  'MBX Biosciences reported topline 12-week results from the Phase 1 multiple ascending dose (MAD) Part C study on December 9, 2026. The study enrolled 54 participants (41 on MBX 4291, 13 on placebo). At the highest dose (180 mg monthly), participants lost up to 10.6% of body weight at 12 weeks, compared to approximately 0.3% in the placebo group — a placebo-adjusted loss of roughly 10.3%. The pharmacokinetic half-life of 26–28 days was confirmed, and all participants reached once-monthly dosing by Month 2 after a 4-week weekly titration. No serious adverse events were reported, and no participants discontinued due to nausea, vomiting, diarrhea, or constipation. These are early-treatment Phase 1 results from a small sample; the company plans a Phase 2b trial starting in H2 2027 to establish full efficacy at steady-state dosing.'
);

-- FAQ 3
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'Is MBX 4291 available for use and what is its current legal status?',
  'MBX 4291 is an investigational drug in Phase 1 clinical development and is not approved by the FDA or any other regulatory agency. It is not available for clinical use, compounding, or purchase outside of MBX Biosciences'' registered clinical trials. The compound is a Research Only compound from a regulatory standpoint — meaning it has demonstrated adequate Phase 1 safety data to advance in clinical trials, but efficacy and long-term safety have not been established. The next planned step is a Phase 2b trial expected to begin in the second half of 2027. As with all investigational obesity drugs, MBX 4291 should not be compared to or substituted for approved treatments without guidance from a licensed healthcare provider.'
);

-- ============================================================
-- Link FAQs to Peptide (using subquery to get IDs)
-- ============================================================
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT p.id, f.id FROM Peptides p, FAQs f
WHERE p.slug = 'mbx-4291'
  AND f.question IN (
    'What makes MBX 4291 different from semaglutide and tirzepatide?',
    'What did the Phase 1 trial of MBX 4291 show?',
    'Is MBX 4291 available for use and what is its current legal status?'
  );
