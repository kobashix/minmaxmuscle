-- MinMaxMuscle D1 Inserts — 2026-11-30
-- Database: ffdc0a4e-5374-4a7c-bcae-1fb58188a774
-- Schema: actual column names confirmed from functions/peptides/[slug].js
-- Compounds: KPV (Lys-Pro-Val — anti-inflammatory alpha-MSH tripeptide)
--            Semax (ACTH 4-7 heptapeptide — cognitive/neuroprotective)
-- Discovery trigger: HHS interim enforcement discretion policy (October 29, 2026) naming
--   KPV and Semax among six peptides newly authorized for 503A compounding; both had been
--   overlooked in prior discovery runs despite peer-reviewed preclinical/clinical evidence.
--   KPV: PMC12595317 (tripeptide wound healing review); Semax: 30+ yr Russian clinical record,
--   n=110 stroke BDNF trial, Acta Naturae 2025 Alzheimer mouse study.
-- Apply via: wrangler d1 execute ffdc0a4e-5374-4a7c-bcae-1fb58188a774 --file d1_pending/2026-11-30_inserts.sql
-- Or via Cloudflare Dashboard > D1 > ffdc0a4e-5374-4a7c-bcae-1fb58188a774 > Console
-- NOTE: Run AFTER all prior INSERT files in chronological order through 2026-11-29_inserts.sql

-- ============================================================
-- PEPTIDE: KPV (Lys-Pro-Val)
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'KPV',
  'kpv',
  'Skin & Hair Health',
  'Anti-inflammatory tripeptide derived from alpha-MSH C-terminus; preclinical data for skin wound healing and gut mucosal repair via NF-κB inhibition; HHS interim 503A compounding authorization (October 2026) for topical and oral formulations',
  'KPV (Lys-Pro-Val) is a naturally occurring tripeptide fragment of alpha-melanocyte-stimulating hormone (α-MSH), corresponding to the ACTH 11-13 amino acid region. It is one of the smallest peptide fragments known to retain the anti-inflammatory signaling properties of its parent hormone. At just three amino acids — lysine, proline, and valine (molecular weight ~340.4 Da) — it is small enough to penetrate skin barriers and withstand oral delivery conditions better than longer peptide sequences.

What Is KPV?: KPV occupies a unique position in peptide research: it is a naturally occurring fragment of an endogenous human signaling molecule (α-MSH) that retains biological activity in isolation. The parent hormone α-MSH is cleaved from the larger ACTH prohormone and plays roles in pigmentation, inflammation, and energy balance via melanocortin receptor signaling. KPV represents the C-terminal domain responsible for anti-inflammatory effects. Because it derives from an endogenous peptide, it is theorized to have favorable tolerability, though no human clinical trials have tested this directly.

Mechanism of Action: KPV's anti-inflammatory mechanism operates through inhibition of the NF-κB (nuclear factor kappa-light-chain-enhancer of activated B cells) and IKK (IκB kinase) signaling cascades — master regulators of inflammatory gene expression. By blocking these pathways, KPV reduces transcription and secretion of pro-inflammatory cytokines including IL-1β and TNF-α, while studies show concurrent elevation of the anti-inflammatory cytokine IL-10. This cytokine profile — reduced pro-inflammatory and elevated anti-inflammatory signals — is consistent with the wound-healing and mucosal protective effects seen in rodent models. Separately from the cytokine pathway, KPV has demonstrated antimicrobial activity against MRSA in wound models, suggesting a dual anti-inflammatory and antimicrobial mechanism relevant to infected wound healing.

Preclinical Evidence: A 2025 peer-reviewed review in the International Journal of Medical Sciences (PMC12595317) covering tripeptides in wound healing and skin regeneration provides the most comprehensive synthesis of KPV''s preclinical evidence. Key findings from rodent studies using KPV-loaded mucoadhesive hydrogel formulations in chemotherapy-induced oral mucositis models include: statistically significant reduction in IL-1β and TNF-α in mucosal tissue; significantly elevated IL-10 (anti-inflammatory); accelerated mucosal wound closure; and bactericidal activity against MRSA in contaminated lesion models. Separate in vitro data show direct anti-inflammatory effects in intestinal epithelial cell lines, suggesting potential for oral delivery targeting gut mucosal inflammation (IBD-adjacent research context). No completed human clinical trials exist.

HHS Compounding Policy (2026): On October 29, 2026, the U.S. Department of Health and Human Services (HHS) published an interim enforcement discretion policy in the Federal Register authorizing 503A compounding pharmacies, federal facilities, and licensed physicians to compound KPV in topical and oral formulations while FDA conducts formal rulemaking on whether to add KPV to the 503A Bulks List. This policy followed an FDA Pharmacy Compounding Advisory Committee (PCAC) vote in July 2026 that recommended KPV for consideration. The HHS policy does not constitute FDA approval and does not confirm safety or efficacy; it creates a conditional interim pathway that may be revoked if safety signals emerge. Individual state pharmacy boards may impose additional restrictions.

Comparison to Related Compounds: KPV is mechanistically related to but distinct from two other skin-relevant compounds on this site. OS-01 (Pep 14) operates as a senomorphic peptide that modulates senescent cell SASP through a different upstream pathway. BPC-157, well-known in the research community, operates via growth factor receptor signaling and systemic organ-protective mechanisms. KPV is upstream of both — acting directly at the NF-κB/IKK inflammatory signaling level as a melanocortin-pathway fragment. It is also smaller than BPC-157 (3 vs. 15 amino acids), which affects pharmacokinetics.

Research Context: KPV''s evidence base is entirely preclinical as of 2026. All human data are absent. The peptide''s natural origin, small size, and well-characterized mechanism make it an attractive research target, but peer-reviewed human clinical trial data are needed before any therapeutic claims can be substantiated. The HHS compounding authorization represents regulatory recognition of its research interest, not evidence of efficacy.

Research compounds discussed for educational purposes. Not FDA-approved for human use where applicable. Consult a healthcare provider before use.',
  'Lys-Pro-Val, Alpha-MSH C-terminal fragment, ACTH 11-13 fragment, KPV tripeptide',
  'Research Only',
  'Tripeptide (3 amino acids); sequence: Lys-Pro-Val (Lysine-Proline-Valine); molecular weight: ~340.4 Da; origin: C-terminal fragment of alpha-melanocyte-stimulating hormone (α-MSH / ACTH 11-13); mechanism: NF-κB and IKK pathway inhibition; reduces IL-1β and TNF-α, elevates IL-10; antimicrobial activity (MRSA) in wound models; routes in research: topical, oral, local injection; HHS 503A compounding (October 2026): topical and oral formulations authorized pending formal rulemaking',
  'https://www.ncbi.nlm.nih.gov/pmc/articles/PMC12595317/ (tripeptide wound healing review, Int J Med Sci 2025),https://www.medsci.org/v22p4175.htm (same review, alternate URL),https://www.raps.org/resource/hhs-will-permit-compounding-of-six-peptides-ahead-of-formal-rulemaking.html (HHS compounding policy Oct 2026),https://www.healio.com/news/primary-care/20261029/hhs-further-loosens-restrictions-for-several-peptides (HHS policy news)',
  77,
  '2026-11-30',
  NULL
);

-- ============================================================
-- FAQs: KPV (3 questions)
-- ============================================================

-- FAQ 1
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is KPV and where does it come from?',
  'KPV (Lys-Pro-Val) is a naturally occurring tripeptide fragment of alpha-melanocyte-stimulating hormone (α-MSH), corresponding to the ACTH 11-13 amino acid region. It is one of the smallest peptide fragments known to retain anti-inflammatory signaling properties of the parent hormone. At just three amino acids — lysine, proline, and valine — it has favorable stability and penetration characteristics for topical and oral formulations. Because it derives from an endogenous human signaling molecule, it is theorized to have inherently favorable tolerability, though no human clinical trial data exist to confirm this.'
);

-- FAQ 2
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What does preclinical KPV research show?',
  'Preclinical studies using KPV-loaded hydrogel formulations in rodent models of chemotherapy-induced oral mucositis showed significantly reduced pro-inflammatory cytokines (IL-1β, TNF-α) and elevated anti-inflammatory IL-10. Wound closure research demonstrates accelerated healing in skin models. Separate experiments found antibacterial activity against MRSA in contaminated wound models. Mechanistic studies point to inhibition of NF-κB and IKK signaling cascades as the primary anti-inflammatory pathway. In vitro data in intestinal epithelial cell lines also suggest potential for oral formulations targeting gut mucosal inflammation. No completed human clinical trials have been conducted as of 2026.'
);

-- FAQ 3
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is KPV''s current legal and regulatory status in the United States?',
  'KPV is not FDA-approved for any indication. It is classified as a research compound. In October 2026, HHS announced an interim enforcement discretion policy allowing 503A compounding pharmacies and licensed physicians to compound KPV in topical and oral formulations while formal FDA rulemaking proceeds. This follows an FDA Pharmacy Compounding Advisory Committee vote in July 2026 recommending KPV for the 503A Bulks List. The HHS policy does not constitute approval or confirm safety or efficacy. Individual states may impose additional restrictions beyond the federal policy.'
);

-- ============================================================
-- Link KPV FAQs to Peptide
-- ============================================================
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT p.id, f.id FROM Peptides p, FAQs f
WHERE p.slug = 'kpv'
  AND f.question IN (
    'What is KPV and where does it come from?',
    'What does preclinical KPV research show?',
    'What is KPV''s current legal and regulatory status in the United States?'
  );

-- ============================================================
-- PEPTIDE: Semax
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'Semax',
  'semax',
  'Cognitive & Neuroprotective',
  'Synthetic ACTH 4-7 heptapeptide analog; 30+ years Russian clinical use for ischemic stroke and cognitive impairment; human evidence includes BDNF-elevating stroke trial (n=110); mechanism via BDNF/TrkB upregulation and dopaminergic/serotonergic modulation; HHS interim 503A compounding authorization (October 2026) for intranasal formulations',
  'Semax is a synthetic heptapeptide derived from a fragment of adrenocorticotropic hormone (ACTH), specifically the ACTH 4-7 sequence (Met-Glu-His-Phe) with a stabilizing C-terminal Pro-Gly-Pro extension. The full sequence is Met-Glu-His-Phe-Pro-Gly-Pro (molecular weight ~887.1 Da). It was developed in Russia in the 1980s–1990s through collaboration between the Institute of Molecular Genetics of the Russian Academy of Sciences and the Institute of Biomedical Chemistry, and has been registered as a pharmaceutical drug in Russia since the early 1990s. It has been used clinically in Russia for over 30 years for ischemic stroke, cognitive impairment, and optic neuritis, primarily via intranasal administration.

What Is Semax?: The parent compound ACTH 4-7 is a natural fragment of ACTH. The 4-7 fragment has memory-enhancing and neuroprotective properties in animals, but it is rapidly metabolized. Semax was developed by adding a Pro-Gly-Pro extension that protects the peptide from enzymatic degradation, extends its half-life, and enhances its ability to penetrate the blood-brain barrier via the intranasal route (bypassing the BBB via olfactory and trigeminal nerve pathways into the central nervous system). The result is a metabolically stable, intranasally active neuropeptide with well-characterized central nervous system effects in both animal models and Russian clinical practice.

Mechanism of Action: Semax''s most studied mechanism is upregulation of brain-derived neurotrophic factor (BDNF) and activation of its primary receptor, TrkB (tropomyosin receptor kinase B). BDNF is essential for neuronal survival, synaptic plasticity, long-term potentiation (the cellular basis of memory), and neurogenesis. Elevated BDNF is associated with better cognitive function, improved recovery from neurological injury, and neuroprotection against neurodegenerative processes. Semax-induced BDNF elevation has been documented both in animal models and in one published human trial (see below). Beyond BDNF, Semax modulates dopaminergic and serotonergic neurotransmitter systems — pathways central to mood, motivation, working memory, and cognitive performance. Additional mechanisms include sigma receptor activity contributing to neuroprotection, and antioxidant effects in amyloid-beta/copper-induced oxidative stress models relevant to Alzheimer''s disease pathology (2025 Bioinorganic Chemistry and Applications).

Human Clinical Evidence: The strongest human evidence is in ischemic stroke. A published clinical trial involving 110 ischemic stroke patients administered intranasal Semax at 6,000 µg/day across two 10-day treatment courses. The primary finding was a statistically significant increase in plasma BDNF levels in the Semax treatment group versus controls. This provides direct human evidence that Semax elevates BDNF via the intranasal route in a clinical population. Smaller Russian studies across multiple decades document cognitive improvements in patients with various forms of cognitive impairment. Russian clinical use also includes optic neuritis, where anecdotal and small-study evidence suggests neuroprotective effects on visual recovery.

Western Evidence Limitations: Western-standard large randomized controlled trials of Semax for cognitive enhancement in healthy individuals do not exist. The 30-year Russian clinical record, while extensive, is documented primarily in Russian-language publications with limited international peer review by Western standards. The most robust single-finding in Western-accessible literature remains the BDNF elevation data in the stroke cohort. A 2025 Acta Naturae study (a Russian Academy of Sciences journal, peer-reviewed in English) demonstrated improved performance on the open field test, novel object recognition, and Barnes maze in transgenic Alzheimer''s mouse models. A 24-subject fMRI study examined acute effects of Semax on default mode network connectivity in healthy volunteers, confirming central nervous system activity but not efficacy for cognitive outcomes.

HHS Compounding Policy (2026): On October 29, 2026, HHS published an interim enforcement discretion policy authorizing 503A compounding pharmacies, federal facilities, and licensed physicians to compound Semax in intranasal formulations. This followed an FDA PCAC vote in July 2026 recommending Semax for the 503A Bulks List. The policy does not constitute FDA approval and does not confirm safety or efficacy; it creates a conditional interim pathway that reflects regulatory recognition of Semax''s decades-long research record and clinical use history outside the US. The intranasal route-only restriction in the HHS policy (subcutaneous and systemic routes not covered) reflects the established evidence base.

Comparison to Other Cognitive Peptides on This Site: Epitalon (staged November 7, 2026) is a telomerase-activating tetrapeptide with primarily anti-aging and endocrine mechanisms; it has also accumulated its evidence base primarily in Russian clinical research. Semax is mechanistically distinct — operating via BDNF/neurotrophin signaling rather than telomere biology. MOTS-c (staged November 6, 2026) is a mitochondria-encoded peptide acting on metabolic and longevity pathways. Semax is the site''s first cognitive/neuroprotective peptide with a Russian clinical record and direct BDNF-mechanism human evidence.

Research compounds discussed for educational purposes. Not FDA-approved for human use where applicable. Consult a healthcare provider before use.',
  'Heptapeptide ACTH 4-7 analog, Met-Glu-His-Phe-Pro-Gly-Pro, Semax intranasal, ACTH 4-7 nootropic',
  'Research Only',
  'Heptapeptide (7 amino acids); sequence: Met-Glu-His-Phe-Pro-Gly-Pro; molecular weight: ~887.1 Da; origin: synthetic analog of ACTH 4-7 fragment with stabilizing C-terminal Pro-Gly-Pro extension; primary route: intranasal (bypasses BBB via olfactory/trigeminal pathways); mechanism: BDNF and TrkB receptor upregulation; dopaminergic and serotonergic modulation; sigma receptor neuroprotection; antioxidant in amyloid-beta models; registered pharmaceutical drug in Russia since early 1990s; HHS 503A compounding (October 2026): intranasal formulations authorized pending formal rulemaking',
  'https://pdfs.semanticscholar.org/7ccf/4ad4a72165c8aa83be280ddb598951c0f9bc.pdf (Semantic Scholar: potential of peptide drug Semax review),https://www.raps.org/resource/hhs-will-permit-compounding-of-six-peptides-ahead-of-formal-rulemaking.html (HHS compounding policy Oct 2026),https://www.healio.com/news/primary-care/20261029/hhs-further-loosens-restrictions-for-several-peptides (HHS policy news),https://meto.co/blog/semax-selank-cognitive-peptides (Semax and Selank cognitive evidence review 2026)',
  78,
  '2026-11-30',
  NULL
);

-- ============================================================
-- FAQs: Semax (3 questions)
-- ============================================================

-- FAQ 1
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is Semax and how does it work?',
  'Semax is a synthetic heptapeptide derived from ACTH 4-7 (Met-Glu-His-Phe) with a stabilizing Pro-Gly-Pro C-terminal extension. This modification protects it from enzymatic degradation and enhances central nervous system penetration via the intranasal route, bypassing the blood-brain barrier through olfactory and trigeminal nerve pathways. Its primary mechanism is upregulation of brain-derived neurotrophic factor (BDNF) and activation of TrkB receptors — a pathway central to neuroplasticity, memory consolidation, and neuronal survival. It also modulates dopaminergic and serotonergic systems and shows neuroprotective activity in oxidative stress models relevant to Alzheimer''s pathology.'
);

-- FAQ 2
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What human evidence exists for Semax?',
  'Most clinical evidence comes from Russian research conducted over 30 years, where Semax is a registered pharmaceutical drug prescribed for stroke recovery, cognitive impairment, and optic neuritis. The strongest published finding is a clinical trial in 110 ischemic stroke patients demonstrating that intranasal Semax (6,000 µg/day across two 10-day courses) produced statistically significant increases in plasma BDNF. Smaller Russian studies document cognitive improvements in impairment patients. Western evidence is limited: a 24-subject fMRI study showed acute effects on default mode network connectivity, and a 2025 Acta Naturae study reported improved cognitive performance in transgenic Alzheimer''s mouse models. No large-scale Western randomized controlled trial for cognitive enhancement in healthy individuals has been completed.'
);

-- FAQ 3
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is Semax''s current legal status in the United States?',
  'Semax is not FDA-approved for any indication in the United States. It has been a registered pharmaceutical drug in Russia since the early 1990s. In the US, it is classified as a research compound. In October 2026, HHS issued an interim enforcement discretion policy permitting 503A compounding pharmacies and licensed physicians to compound Semax in intranasal formulations, pending formal FDA rulemaking. Only the intranasal route is covered by this policy (not subcutaneous or other systemic routes). This does not constitute FDA approval or evidence of safety or efficacy under US regulatory standards. Individual states may impose additional restrictions.'
);

-- ============================================================
-- Link Semax FAQs to Peptide
-- ============================================================
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT p.id, f.id FROM Peptides p, FAQs f
WHERE p.slug = 'semax'
  AND f.question IN (
    'What is Semax and how does it work?',
    'What human evidence exists for Semax?',
    'What is Semax''s current legal status in the United States?'
  );
