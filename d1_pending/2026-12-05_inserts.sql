-- MinMaxMuscle D1 Inserts — 2026-12-05
-- Compound: FOXO4-DRI (rank 83)
-- Discovery source: WebSearch — Frontiers in Bioengineering and Biotechnology (Jan 2026) + Cell (2017)
-- Note: Cloudflare D1 API blocked (no CLOUDFLARE_API_TOKEN in .env). Apply manually via apply_d1_pending.py.

-- Step 1: Insert FOXO4-DRI into Peptides
INSERT OR IGNORE INTO Peptides (name, slug, category, primary_focus, research_summary, nicknames, legal_status, molecular_data, sources, rank, updated_at, forum_topic_url)
VALUES (
  'FOXO4-DRI',
  'foxo4-dri',
  'Longevity',
  'Senolytic peptide — selective clearance of senescent "zombie" cells via FOXO4-p53 disruption to restore tissue function and extend healthspan',
  'FOXO4-DRI is a 34-amino acid D-retro-inverso (DRI) peptide engineered to selectively eliminate senescent cells — often called "zombie cells" — that accumulate in aging tissues and drive chronic inflammation. Its mechanism targets the FOXO4-p53 protein-protein interaction: in senescent cells, FOXO4 anchors p53 in the nucleus, suppressing apoptosis and locking the cell in a state where it continuously secretes the Senescence-Associated Secretory Phenotype (SASP) — a cocktail of pro-inflammatory cytokines (IL-6, IL-8), matrix metalloproteinases, and growth factors that damage surrounding tissue. FOXO4-DRI competitively disrupts this interaction, freeing p53 to translocate out of the nucleus and activate the intrinsic apoptosis cascade exclusively in senescent cells. Because healthy cells do not rely on FOXO4 to retain p53, they are unaffected by the peptide. The D-retro-inverso design (D-amino acids in reverse sequence) confers protease resistance compared to the natural L-peptide counterpart, extending its half-life in vivo. The foundational 2017 Cell paper by Baar et al. (Groningen/Mayo) demonstrated that FOXO4-DRI cleared p16Ink4a+ senescent cells in three mouse models — a naturally aged cohort, a XpdTTD/TTD progeroid model, and chemotherapy-induced senescence — and produced measurable improvements in healthspan markers: restored sprint distance and grip strength, improved fur density, and improved renal function. A 2026 paper in Frontiers in Bioengineering and Biotechnology extended the data to vascular aging, showing that FOXO4-DRI improves endothelial function and delays vascular aging in aged mice via the p53/BCL-2/Caspase-3 signaling axis. No human clinical trials have been conducted. Cleara Biotech (Netherlands) was formed to advance the FOXO4-p53 axis into clinical development.',
  'Zombie cell killer, FOXO4p53-interfering peptide, FOXO4 DRI',
  'Research Only',
  '34-amino acid D-retro-inverso peptide; sequence is the retro-inverso mirror image of FOXO4 residues spanning its p53-interaction domain; D-amino acid composition confers resistance to endogenous proteases; molecular weight ~3.8 kDa; soluble in aqueous buffers; in vitro half-life substantially longer than the equivalent L-peptide',
  'Baar MP et al. Targeted Apoptosis of Senescent Cells Restores Tissue Homeostasis in Response to Chemotoxicity and Aging. Cell. 2017;169(1):132-147.e13. DOI 10.1016/j.cell.2017.02.031 | Frontiers in Bioengineering and Biotechnology 2026 (pub Jan 15, 2026): FOXO4-DRI improves vascular function and delays vascular aging via disruption of FOXO4-p53 interaction. DOI 10.3389/fbioe.2025.1729166',
  83,
  '2026-12-05',
  NULL
);

-- Step 2: Insert FAQs for FOXO4-DRI
-- FAQ 1
INSERT INTO FAQs (question, answer)
VALUES (
  'How does FOXO4-DRI kill senescent cells without harming healthy cells?',
  'In senescent cells, the transcription factor FOXO4 physically binds to p53 and anchors it in the nucleus, suppressing the apoptosis program and keeping the cell alive in its inflammatory, zombie-like state. FOXO4-DRI mimics the FOXO4 p53-binding domain and competitively displaces FOXO4 from p53. Once p53 is free, it exits the nucleus and activates the intrinsic mitochondrial apoptosis pathway, triggering controlled cell death. Healthy cells do not use this FOXO4-p53 nuclear retention mechanism to survive, so their p53 behavior is unaffected by the peptide. The selectivity is therefore structural and cell-state-dependent, not concentration-dependent, which is a key safety feature distinguishing senolytics from non-selective cytotoxic approaches.'
);

-- Step 2b: Store FAQ 1 ID and link
INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'foxo4-dri'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 2
INSERT INTO FAQs (question, answer)
VALUES (
  'What human data exists for FOXO4-DRI, and is it in clinical trials?',
  'As of late 2026, FOXO4-DRI has not entered formal human clinical trials. All published evidence is preclinical: the foundational 2017 Cell study used naturally aged mice and two progeroid mouse models, and a 2026 Frontiers in Bioengineering and Biotechnology paper demonstrated vascular aging benefits in aged mouse models. Cleara Biotech was formed to advance the FOXO4-p53 axis into the clinic, but its current focus is on characterizing the interaction mechanistically rather than on the FOXO4-DRI peptide itself. The absence of human data means no dosing, safety, or efficacy conclusions can be drawn for people. Researchers use it as a pharmacological probe to study senescence biology; any self-administration outside a clinical trial setting is unvalidated and carries unknown risks.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'foxo4-dri'),
  (SELECT MAX(id) FROM FAQs);

-- FAQ 3
INSERT INTO FAQs (question, answer)
VALUES (
  'What is the difference between a senolytic peptide like FOXO4-DRI and a senomorphic peptide like OS-01?',
  'Senolytics and senomorphics both target senescent cells but use fundamentally different strategies. FOXO4-DRI is a senolytic: it eliminates senescent cells entirely by triggering their apoptosis. The benefit is permanent removal of the cell and its ongoing inflammatory SASP secretions from the tissue. Senomorphics like OS-01 (a cosmetic topical peptide) take a gentler approach: they leave senescent cells alive but suppress the SASP output — reducing IL-6, IL-8, matrix metalloproteinases and other pro-inflammatory factors the cells emit. Senomorphics are considered more appropriate for cosmetic topical use because they modulate rather than ablate cells. For systemic rejuvenation, senolytics are the more radical tool — permanently clearing the senescent cell burden — but their risk/benefit profile in humans remains uncharacterized. Neither approach is FDA-approved for anti-aging or senolysis indications.'
);

INSERT INTO Peptide_FAQs (peptide_id, faq_id)
SELECT
  (SELECT id FROM Peptides WHERE slug = 'foxo4-dri'),
  (SELECT MAX(id) FROM FAQs);
