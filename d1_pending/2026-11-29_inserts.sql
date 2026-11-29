-- MinMaxMuscle D1 Inserts — 2026-11-29
-- Database: ffdc0a4e-5374-4a7c-bcae-1fb58188a774
-- Schema: actual column names confirmed from functions/peptides/[slug].js
-- Compounds: OS-01 (Pep 14 / OSCP1 — OneSkin senomorphic peptide)
-- Discovery trigger: WebSearch — peer-reviewed cosmetic RCT publications (2024-2025, J Cosmetic Dermatology,
--   Int J Cosmetic Science); systemic inflammation reduction in body lotion pilot; not previously staged
-- Apply via: wrangler d1 execute ffdc0a4e-5374-4a7c-bcae-1fb58188a774 --file d1_pending/2026-11-29_inserts.sql
-- Or via Cloudflare Dashboard > D1 > ffdc0a4e-5374-4a7c-bcae-1fb58188a774 > Console
-- NOTE: Run AFTER all prior INSERT files in chronological order through 2026-11-28_inserts.sql

-- ============================================================
-- PEPTIDE: OS-01 (Pep 14 / OSCP1)
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'OS-01 (Pep 14)',
  'os-01',
  'Skin & Hair Health',
  'Senomorphic peptide targeting senescent cell SASP in skin; peer-reviewed RCT data showing improved skin barrier function, reduced trans-epidermal water loss, and reduced systemic inflammation markers in older adults; topical cosmetic application with longevity-biology mechanistic basis',
  'OS-01 is a synthetic 11-amino acid peptide developed by OneSkin Technologies (San Francisco) as the active ingredient in its OS-01 FACE, OS-01 BODY, and OS-01 EYE topical product lines. In the longevity biology literature it is catalogued as Pep 14 or OSCP1. It is classified as a senomorphic peptide — meaning it modulates the behavior of senescent skin cells rather than killing them, as a senolytic would. Its mechanism targets the Senescence-Associated Secretory Phenotype (SASP), the pro-inflammatory signaling cascade that senescent cells release into their tissue microenvironment.

What Is OS-01?: OS-01 was identified through a computational screening and amino-acid scanning pipeline at OneSkin. From an initial screen of hundreds of peptide sequences, the team built a 764-candidate library using systematic amino acid substitution, and second-round screening identified Pep 14 (OS-01) as the top candidate based on cellular senescence modulation in human dermal fibroblast models. The peptide sequence has not been publicly disclosed; it is protected as trade secret and by patent. It was first described in the peer-reviewed literature as "Pep 14" or "OS-01 (Peptide 14)" in OneSkin-affiliated publications.

Mechanism of Action: Senescent cells accumulate in the dermis and epidermis with aging. Rather than replicating normally, they enter a permanent growth arrest and begin secreting a pro-inflammatory cocktail — SASP factors including IL-6, IL-8, IL-1α, MMP-3, and other cytokines and proteases — that degrades the extracellular matrix, impairs barrier function, and promotes a local and potentially systemic low-grade inflammation. OS-01 acts as a senomorphic modulator: it reduces SASP factor secretion without inducing cell death. In vitro studies using human dermal fibroblasts show that OS-01 reduces markers of cellular senescence (SA-β-galactosidase staining, p16INK4a expression) induced by multiple stressors including UV radiation, chronological aging, Hutchinson-Gilford Progeria Syndrome (HGPS), and genotoxic agents. The downstream effect is a tissue microenvironment with less chronic inflammation, improved extracellular matrix integrity, and preserved skin barrier function.

Systemic Dimension: The body lotion trial (described below) reported a reduction in systemic inflammation markers — including C-reactive protein (CRP) — following 12 weeks of full-body topical application in women over 60. This raises the hypothesis that the peptide''s SASP-modulating effects on dermal senescent cells may reduce local pro-inflammatory secretion enough to measurably reduce circulating inflammatory biomarkers. If replicated, this would position OS-01 within the broader ''inflammaging'' intervention space rather than purely as a cosmetic compound. The finding requires replication in larger, independently funded trials.

Clinical Evidence — Split-Face RCT (2024): A randomized, double-blind, vehicle-controlled split-face study in 22 participants published in the Journal of Cosmetic Dermatology (February 2024; PMID 38400612) applied OS-01 FACE to one half of the face and vehicle to the other for 12 weeks. The primary finding was a statistically significant improvement in trans-epidermal water loss (TEWL) on the OS-01 side compared with the vehicle side, indicating improved epidermal barrier function. Secondary findings included improvements in wrinkle depth and skin texture on the OS-01 side, though TEWL was the most rigorously supported endpoint. Study limitations: n=22 is a small sample; all authors had a commercial relationship with OneSkin; vehicle control used a different commercial moisturizer, introducing a confound.

Clinical Evidence — Body Lotion Pilot Trial (2025): A randomized, double-blind trial published in the Journal of Cosmetic Dermatology (2025; PMC12127787) enrolled 52 women aged 61–85 and compared OS-01 BODY lotion with a standard commercial body lotion applied twice daily for 12 weeks. Primary outcomes: (1) improved skin barrier function (TEWL reduction) on the OS-01 arm; (2) statistically significant reduction in systemic inflammation markers in the OS-01 arm. The study also reported improvements in skin hydration and texture. This is notable because it is the first peer-reviewed study to show a potential systemic anti-inflammatory effect from OS-01, though the absolute change in CRP and the control product characteristics limit interpretation. Same commercial-interest limitation applies.

Clinical Evidence — Periorbital Trial (2025): A 12-week single-arm study of 22 participants aged 47–65 published in the International Journal of Cosmetic Science (2025) evaluated OS-01 EYE applied twice daily. Outcomes: significantly improved periorbital skin hydration, firmness, and elasticity; no adverse events. As a single-arm study, absence of a control group limits the strength of conclusions.

Research Context: OS-01 sits at the intersection of senescent biology and cosmeceuticals — a category with high commercial interest and variable regulatory and scientific rigor. The peer-reviewed clinical data is genuine and published in legitimate journals, but the sample sizes are small and the conflict-of-interest context (all studies conducted or co-funded by OneSkin) warrants independent replication. The senomorphic mechanism is scientifically credible and consistent with broader research on tissue rejuvenation via SASP modulation. The systemic inflammation finding, if robustly replicated, would be significant.

Availability: OS-01 products (OS-01 FACE, OS-01 BODY, OS-01 EYE) are commercially available as cosmetics through OneSkin Technologies'' direct-to-consumer website. As a cosmetic ingredient, OS-01 is not subject to FDA drug approval requirements, and no IND or pharmaceutical trial is currently registered.

Research compounds discussed for educational purposes. Not FDA-approved for human use where applicable. Consult a healthcare provider before use.',
  'Pep 14, OSCP1, OS-01 EYE, OS-01 FACE, OS-01 BODY, OS-01 peptide, OneSkin peptide',
  'Cosmetic Grade',
  'Synthetic 11-amino acid peptide (exact sequence proprietary / not publicly disclosed); topical application; mechanism: senomorphic SASP modulation in senescent dermal fibroblasts and keratinocytes; reduces SA-β-galactosidase activity, p16INK4a expression; reduces pro-inflammatory SASP cytokines (IL-6, IL-8, MMP-3); in vivo endpoints: TEWL, skin hydration, firmness, elasticity, systemic CRP; developer: OneSkin Technologies (San Francisco, CA)',
  'https://pubmed.ncbi.nlm.nih.gov/38400612/ (split-face RCT, J Cosmetic Dermatology 2024),https://pmc.ncbi.nlm.nih.gov/articles/PMC12127787/ (body lotion pilot, J Cosmetic Dermatology 2025),https://lifespan.io/news/os-01-peptide-tested-in-skin-aging-pilot-study/ (independent review),https://pmc.ncbi.nlm.nih.gov/articles/PMC11975214/ (body lotion pilot PMC)',
  76,
  '2026-11-29',
  NULL
);

-- ============================================================
-- FAQs: OS-01 (3 questions)
-- ============================================================

-- FAQ 1
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What makes OS-01 a "senomorphic" peptide rather than a senolytic?',
  'Senolytics (such as navitoclax or the quercetin+dasatinib combination) kill senescent cells by overriding the apoptosis resistance that keeps them alive. This eliminates the senescent cell entirely but can also affect non-senescent cells and may not be appropriate for all contexts. Senomorphics like OS-01 take a different approach: they leave the senescent cell alive but suppress or modulate its Senescence-Associated Secretory Phenotype (SASP) — the pro-inflammatory cocktail of cytokines, proteases, and growth factors the cell releases. In skin, this means the peptide reduces IL-6, IL-8, MMP-3, and other SASP factors secreted by aging dermal fibroblasts and keratinocytes, thereby reducing chronic low-grade tissue inflammation (inflammaging) without directly removing cells. The senomorphic approach is considered safer for topical cosmetic use because it modulates rather than ablates cells — an important distinction when no IND or medical oversight is involved. Whether senomorphic or senolytic is more effective for skin rejuvenation is an open research question.'
);

-- FAQ 2
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What do the peer-reviewed human trials actually show for OS-01?',
  'Three peer-reviewed studies have been published, all by OneSkin-affiliated authors: (1) A 2024 split-face RCT (n=22, 12 weeks, Journal of Cosmetic Dermatology) showed statistically significant improvement in trans-epidermal water loss (TEWL) on the OS-01 FACE side versus vehicle, indicating improved epidermal barrier function. Wrinkle depth and texture also improved. (2) A 2025 body lotion pilot (n=52 women aged 61–85, Journal of Cosmetic Dermatology) showed improved TEWL and — notably — a reduction in systemic inflammation markers (including CRP) in the OS-01 BODY arm versus standard lotion. (3) A 2025 single-arm periorbital study (n=22, International Journal of Cosmetic Science) showed improved hydration, firmness, and elasticity around the eyes with no adverse events. The findings are real peer-reviewed clinical data, but all studies are small (n=22–52), all have commercial conflict of interest, and the control conditions vary. Independent replication by third-party investigators has not yet been published. The systemic inflammation finding is the most scientifically interesting but requires larger independent confirmation.'
);

-- FAQ 3
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'Is OS-01 regulated as a drug or a cosmetic, and what does that mean for its evidence standards?',
  'OS-01 is regulated as a cosmetic ingredient in the United States and most other jurisdictions — not as a drug. This means OneSkin does not need to submit an Investigational New Drug (IND) application to the FDA, run Phase 1–3 drug trials, or obtain FDA approval before selling products containing OS-01. The cosmetic classification requires only that ingredients be generally safe, not that they be proven efficacious. As a result, the evidence bar for a cosmetic is lower than for a pharmaceutical: OneSkin can and does sell OS-01 products based on the existing small peer-reviewed trials without conducting the larger, more rigorously controlled trials required for drug approval. The benefit for consumers is that the product is accessible now. The limitation is that the efficacy evidence is at a preliminary stage — small samples, COI-involved investigators, and no independent large-scale confirmatory trials. This is not unusual for cosmeceuticals, but it means readers should interpret the evidence claims with appropriate scientific caution while recognizing that the peer-reviewed clinical work is more rigorous than typical cosmetic marketing claims.'
);

-- ============================================================
-- Link FAQs to Peptide (using subquery to get IDs)
-- ============================================================
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT p.id, f.id FROM Peptides p, FAQs f
WHERE p.slug = 'os-01'
  AND f.question IN (
    'What makes OS-01 a "senomorphic" peptide rather than a senolytic?',
    'What do the peer-reviewed human trials actually show for OS-01?',
    'Is OS-01 regulated as a drug or a cosmetic, and what does that mean for its evidence standards?'
  );
