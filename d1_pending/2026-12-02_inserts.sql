-- MinMaxMuscle D1 Inserts — 2026-12-02
-- Database: ffdc0a4e-5374-4a7c-bcae-1fb58188a774
-- Schema: actual column names confirmed from functions/peptides/[slug].js
-- Compounds: BRP3 (novel hypothalamic peptide — Cell, December 2026)
--            Pep19 (CB1 inverse agonist — early-stage clinical trial)
-- Discovery trigger: BRP3 published in Cell (December 2026) by University of Copenhagen/Stanford —
--   novel hypothalamic peptide showing ~10% weight loss in obese mice over 2 weeks; additive
--   with semaglutide; receptor unknown; meets "significant preclinical data in peer-reviewed journal"
--   criterion (Cell is the highest-impact biology journal).
--   Pep19 (DIIADDEPLT): early-stage RCT published in Diabetes/Metabolism Research and Reviews
--   (PMC12126752, PMID 40450548); n=24, 60 days; 5 mg dose: 17±4.7% visceral fat loss (p<0.05)
--   without lean mass changes; improved sleep quality; unique CB1 inverse agonist mechanism;
--   not in prior discovery logs.
-- Apply via: wrangler d1 execute ffdc0a4e-5374-4a7c-bcae-1fb58188a774 --file d1_pending/2026-12-02_inserts.sql
-- Or via Cloudflare Dashboard > D1 > ffdc0a4e-5374-4a7c-bcae-1fb58188a774 > Console
-- NOTE: Run AFTER all prior INSERT files in chronological order through 2026-12-01_inserts.sql

-- ============================================================
-- PEPTIDE: BRP3
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'BRP3',
  'brp3',
  'Metabolic & Weight Loss',
  'Novel endogenous hypothalamic peptide published in Cell (December 2026); activates discrete PVH hypothalamic circuits for non-aversive appetite suppression and gastric emptying delay; ~10% weight loss in obese mice over 2 weeks; additive with semaglutide; receptor unidentified; no human data',
  'BRP3 is a novel endogenous peptide discovered by researchers at the University of Copenhagen and Stanford University and published in the journal Cell in December 2026. It represents one of the most significant preclinical peptide discoveries of 2026 — not because of its clinical stage (there are no human trials), but because it was published in the highest-impact biology journal and reveals a previously unknown hypothalamic mechanism for controlling appetite and body weight that is distinct from every existing obesity drug target.

What Is BRP3?: BRP3 is derived from the gene BRINP2 (BMP/retinoic acid-inducible neural-specific protein 2), a gene expressed in neurons of the hypothalamus — the brain''s master regulator of energy balance, appetite, and body weight. The peptide name BRP3 stands for BRINP2-derived regulatory peptide 3. The researchers identified BRP3 as an endogenous signaling molecule secreted by hypothalamic neurons that controls feeding behavior and energy expenditure through a mechanism distinct from GLP-1R, leptin, NPY, or any other known appetite-regulating pathway.

Mechanism of Action: The Cell study identifies two complementary mechanisms through which BRP3 reduces food intake and body weight. In the central nervous system, BRP3 activates discrete hypothalamic circuits — specifically increasing the firing rate of paraventricular hypothalamus (PVH) neurons. The PVH is a key integration center for hunger and satiety signals, projecting to the brainstem and peripheral organs. The researchers report that this activation drives non-aversive appetite suppression — meaning food intake decreases without the nausea, discomfort, or aversion behavior associated with some pharmacological appetite suppressants (and, to some extent, with high-dose GLP-1 receptor agonists). Peripherally, BRP3 appears to delay gastric emptying through mechanisms not yet fully characterized, which extends nutrient transit time and prolongs the physiological signal of satiety following a meal. The receptor through which BRP3 exerts these effects has not yet been identified. The researchers confirmed activity through circuit-level methods (calcium imaging, chemogenetics, targeted neuronal silencing), but the molecular receptor target remains a critical open question for drug development. The absence of a known receptor is a significant limitation for translational development: receptor identification will be needed to design optimized analogs, assess off-target safety, and understand species-specificity of the effect.

Preclinical Data (Mice): In the Cell study, obese mice (high-fat diet) treated with BRP3 for two weeks showed approximately 10% body weight loss from baseline. Food intake was reduced without behavioral signs of aversion (no conditioned taste aversion, no changes in food-reward behavior). A combination experiment showed that BRP3 plus semaglutide produced greater weight loss than either treatment alone — suggesting that BRP3''s mechanism is at least partially additive with GLP-1R agonism. This is consistent with the hypothalamic/non-incretin nature of its activity. No NHP or other large-animal data were included in the initial publication. No safety, PK, or toxicology data were reported.

Drug Development Status: BRP3 is not in clinical development. No company has claimed development rights, and no IND application has been filed as of December 2026. The Cell publication is a basic research paper by academic groups, not a sponsored trial or pharmaceutical program. The lack of a known receptor is the primary obstacle to development: without a receptor, rational analog design and pharmacology profiling are severely constrained. This is a research compound in the earliest possible stage — discovery-stage preclinical.

Significance for the Obesity Peptide Field: The Cell publication is significant for several reasons. First, it identifies a new endogenous peptide circuit for appetite control, suggesting that the brain''s natural obesity-prevention system contains pathways not yet targeted by any drug. Second, the additive effect with semaglutide suggests BRP3 could potentially be combined with existing GLP-1R agonists for greater weight loss — a research hypothesis, not a clinical claim. Third, the non-aversive profile in mice (if it translates to humans) could address one of the clinical limitations of GLP-1R agonists — nausea and GI side effects that cause 20–30% discontinuation rates in real-world use. BRP3 is currently a research compound with no human data, no known receptor, and no clinical development timeline.

Research compounds discussed for educational purposes. Not FDA-approved for human use where applicable. Consult a healthcare provider before use.',
  'BRINP2 peptide, BRINP2-derived regulatory peptide 3, hypothalamic appetite peptide',
  'Research Only',
  'Endogenous peptide; derived from BRINP2 (BMP/retinoic acid-inducible neural-specific protein 2) gene product; expressed in hypothalamic neurons; activates paraventricular hypothalamus (PVH) circuits; receptor unknown; molecular weight and amino acid sequence not disclosed in search results (Cell 2026 paper); preclinical: ~10% body weight loss in obese mice over 2 weeks; reduces food intake without aversion; additive with semaglutide; delays gastric emptying (peripheral mechanism); no PK, toxicology, or human data',
  'https://medicalxpress.com/news/2026-12-route-weight-loss-limitations-current.html (MedicalXpress December 2026, University of Copenhagen/Stanford Cell paper coverage),https://gosset.ai/drugs/brp3 (Gosset drug profile — mechanism detail: PVH circuit activation),https://ua.news/en/dovkolo-svitu/novii-peptid-zniziv-masu-tila-mishei-z-ozhirinniam-priblizno-na-10-news-medical (News-Medical coverage — BRP3 10% weight loss in obese mice),https://www.bioxconomy.com/modalities/natural-peptides-tip-the-scale-on-weight-loss-therapeutics (Bioxconomy natural peptides in obesity context)',
  80,
  '2026-12-02',
  NULL
);

-- ============================================================
-- FAQs: BRP3 (3 questions)
-- ============================================================

-- FAQ 1
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is BRP3 and what did the Cell study show?',
  'BRP3 (BRINP2-derived regulatory peptide 3) is a novel endogenous hypothalamic peptide published in the journal Cell in December 2026 by researchers at the University of Copenhagen and Stanford University. It was identified as a natural signaling molecule secreted by hypothalamic neurons that controls feeding and body weight. In the Cell study, obese mice treated with BRP3 for two weeks lost approximately 10% of their body weight, with reduced food intake and no signs of aversive behavior. When combined with semaglutide, the weight loss was greater than either treatment alone. The receptor through which BRP3 acts has not yet been identified, and there are no human trials.'
);

-- FAQ 2
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'How is BRP3 different from GLP-1 receptor agonists like semaglutide?',
  'BRP3 and GLP-1 receptor agonists like semaglutide work through completely different mechanisms. Semaglutide activates GLP-1 receptors in the gut, pancreas, and brain — increasing insulin secretion, slowing gastric emptying, and reducing appetite through pathways involving the vagal nerve and brainstem. BRP3 activates discrete paraventricular hypothalamus (PVH) circuits through an unknown receptor, suppressing appetite through direct hypothalamic signaling that appears not to involve GLP-1R or related incretin pathways. The additive weight loss seen when both are combined in obese mice suggests the two mechanisms are at least partially independent. BRP3 also appears to produce appetite suppression without the aversion or nausea-like behavior associated with high doses of GLP-1R agonists in rodent models — though this has not been tested in humans.'
);

-- FAQ 3
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'Is BRP3 available, and when could it enter human trials?',
  'No. BRP3 is not available for human use, is not in clinical development, and has no IND application as of December 2026. The Cell publication is a discovery-stage academic paper from university researchers, not a sponsored pharmaceutical program. The primary barrier to development is the unknown receptor — without receptor identification, pharmacology profiling, analog optimization, and safety assessment are severely constrained. The timeline from a Cell paper to first-in-human trials typically spans 5–10 years at minimum, and many compounds never make that transition. BRP3 is a scientifically significant discovery that may eventually influence obesity drug development, but it is not a treatment option today and has no confirmed human development timeline.'
);

-- Junction table: BRP3 FAQs
-- (Assumes sequential FAQ IDs; adjust if needed based on current DB state)
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT p.id, f.id FROM Peptides p, FAQs f
WHERE p.slug = 'brp3'
AND f.question IN (
  'What is BRP3 and what did the Cell study show?',
  'How is BRP3 different from GLP-1 receptor agonists like semaglutide?',
  'Is BRP3 available, and when could it enter human trials?'
);

-- ============================================================
-- PEPTIDE: Pep19
-- ============================================================
INSERT OR IGNORE INTO Peptides (
  peptide_name, slug, Category, primary_focus, research_summary,
  nicknames, Status, molecular_data, Sources, rank, "As Of", forum_topic_url
) VALUES (
  'Pep19',
  'pep19',
  'Metabolic & Weight Loss',
  'Synthetic 10-residue CB1 inverse agonist peptide; early-stage RCT (n=24, 60 days): 17% visceral fat loss at 5mg without lean mass changes; improved sleep quality; derived from cyclophilin A fragment; UCP1 upregulation in adipocytes via peripheral CB1 mechanism; well-tolerated with no adverse effects in trial',
  'Pep19 is a synthetic 10-amino acid peptide (sequence: DIIADDEPLT) that acts as an inverse agonist at cannabinoid type 1 receptors (CB1R) in adipose tissue, promoting thermogenesis and visceral fat reduction through a mechanism distinct from GLP-1 receptor agonists, amylin analogs, or any other currently approved obesity pharmacotherapy. It is derived from a modified fragment of cyclophilin A, with a single amino acid substitution (Thr→Ile at position 3) that enhances CB1R inverse agonist activity.

What Is Pep19?: Pep19 was developed as a targeted approach to peripheral CB1R inverse agonism — specifically designed to avoid the central nervous system (CNS) side effects that caused the withdrawal of rimonabant from the European market in 2008. Rimonabant, the first CB1R inverse agonist/antagonist approved for obesity treatment, was effective at reducing body weight but caused severe psychiatric side effects (depression, anxiety, suicidal ideation) because it also blocked CB1R in the brain. Pep19 is designed to work primarily in adipose tissue — the fatty tissue where CB1R plays a key role in controlling fat cell energy metabolism — without crossing the blood-brain barrier. No psychiatric side effects were observed in the clinical trial, though the sample size was small.

Derivation and Structure: Pep19 was identified from a cyclophilin A-derived peptide library. Cyclophilin A is an intracellular protein involved in protein folding, inflammation, and cell signaling. The parent natural sequence is DITADDEPLT; in Pep19, the third amino acid was changed from threonine (T) to isoleucine (I) — yielding DIIADDEPLT — which enhanced CB1R inverse agonist potency in cell assays. This rational single-residue modification is a common peptide drug design strategy for improving target affinity. The original preclinical work describing Pep19 was published in Scientific Reports (Nature Publishing Group) in 2017, establishing the mechanistic and animal evidence base. The 2025/2026 Diabetes/Metabolism Research and Reviews paper (PMC12126752) adds the first human trial data.

Mechanism of Action: Pep19 acts as an inverse agonist at CB1 receptors in adipocytes (fat cells). An inverse agonist is a type of receptor modulator that not only blocks the receptor from activation (like an antagonist) but actively suppresses its baseline constitutive activity — producing a pharmacological effect opposite to what the agonist would produce. CB1R in adipocytes normally promotes lipid storage and inhibits the thermogenic gene UCP1 (uncoupling protein 1). UCP1, when expressed in adipocytes, uncouples mitochondrial proton gradients from ATP synthesis — generating heat rather than storing energy, a process analogous to the thermogenic activity of brown adipose tissue. By acting as a CB1R inverse agonist, Pep19: upregulates UCP1 expression in adipocytes, promoting thermogenesis and shifting fat cells toward energy expenditure rather than storage; activates pERK1/2 and AKT intracellular signaling in 3T3-L1 adipocytes; reduces lipid accumulation; selectively targets visceral adipose tissue based on CB1R density distribution. This mechanism is completely independent of GLP-1R, amylin receptor, leptin, or incretin pathways — making Pep19 a potentially complementary approach to existing obesity pharmacotherapy rather than a competitor.

Clinical Trial Data — Key Finding: The 2025 Diabetes/Metabolism Research and Reviews publication (PMC12126752, PMID 40450548, DOI 10.1002/dmrr.70056) is an early-stage, triple-blind, randomized, placebo-controlled trial. Design: 24 adults with obesity (BMI 30–35), randomized to 2 mg Pep19, 5 mg Pep19, or placebo, taken once daily at bedtime for 60 days. Primary outcome was visceral fat area (measured by DEXA). Secondary outcomes included lean mass, waist/hip/chest measurements, sleep quality, and safety. Results: The 5 mg group showed a statistically significant 17 ± 4.7% reduction in visceral fat from baseline (p < 0.05) compared to placebo. Crucially, lean mass was unchanged — suggesting the fat loss was selective for visceral adipose tissue, which is associated with cardiovascular and metabolic risk. The 2 mg group and placebo did not show statistically significant visceral fat reduction. Sleep quality improved in both Pep19 groups (2 mg and 5 mg) compared to placebo. Pep19 was well-tolerated: no adverse effects were reported in either treatment group. No CNS side effects were observed (consistent with the peripheral CB1R targeting design).

Limitations: The trial is early-stage with significant limitations: n=24 total (approximately 8 per group) is very small; 60-day duration is short; the authors note convenience sampling that may limit generalizability; long-term effects, optimal dosing, and durability of fat loss are unknown; the trial''s funding source (commercial entity) may introduce bias. These results are promising but cannot be considered confirmatory. A larger, longer trial would be needed to establish efficacy and safety.

Sleep Quality Connection: The improvement in sleep quality observed with both Pep19 doses is an unexpected secondary finding. The endocannabinoid system is involved in sleep regulation, and CB1R activity in certain brain regions affects sleep architecture. The researchers hypothesize that Pep19''s peripheral CB1R effects may indirectly affect sleep through reduction in adipose tissue-derived pro-inflammatory signals that disrupt sleep in obese individuals. This is speculative and requires further investigation.

Research compounds discussed for educational purposes. Not FDA-approved for human use where applicable. Consult a healthcare provider before use.',
  'DIIADDEPLT, CB1 inverse agonist peptide, cyclophilin A fragment peptide, peripheral CB1 antagonist peptide',
  'Phase 1 Clinical',
  'Synthetic decapeptide (10 amino acids); sequence: DIIADDEPLT (Asp-Ile-Ile-Ala-Asp-Asp-Glu-Pro-Leu-Thr); modification from parent natural peptide DITADDEPLT (cyclophilin A fragment) — Thr→Ile substitution at position 3; molecular weight: approximately 1051 Da; mechanism: CB1R (cannabinoid type 1 receptor) inverse agonist; site of action: peripheral adipocytes (designed to avoid CNS penetration); intracellular signaling: pERK1/2 and AKT activation; UCP1 upregulation in 3T3-L1 adipocytes; clinical: n=24, 60 days, once-daily bedtime dosing; 5 mg: 17±4.7% visceral fat reduction (DEXA, p<0.05); lean mass unchanged; improved sleep quality; no adverse effects reported; NCT06359327',
  'https://www.ncbi.nlm.nih.gov/pmc/articles/PMC12126752/ (early-stage RCT — Diabetes/Metabolism Research and Reviews, PMID 40450548, DOI 10.1002/dmrr.70056),https://pubmed.ncbi.nlm.nih.gov/40450548/ (PubMed entry — Pep19 clinical trial),https://www.nature.com/articles/s41598-017-13690-9 (original Scientific Reports 2017 paper — preclinical mechanism and animal data),https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5665932/ (PMC version of Scientific Reports 2017 paper),https://www.eurekalert.org/news-releases/1096306 (EurekAlert press release — visceral fat and sleep study)',
  81,
  '2026-12-02',
  NULL
);

-- ============================================================
-- FAQs: Pep19 (3 questions)
-- ============================================================

-- FAQ 1
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What is Pep19 and how does it work for fat loss?',
  'Pep19 (DIIADDEPLT) is a synthetic 10-amino acid peptide that acts as an inverse agonist at cannabinoid type 1 receptors (CB1R) in adipose tissue. By suppressing CB1R activity in fat cells, it upregulates UCP1 (uncoupling protein 1), which promotes thermogenesis — causing fat cells to burn energy as heat rather than store it. In a 60-day early-stage clinical trial of 24 obese adults, the 5 mg dose produced a statistically significant 17% reduction in visceral fat without any change in lean muscle mass, with no adverse effects reported. Pep19 is designed to work peripherally in fat tissue, avoiding the brain-based CB1R blockade that caused psychiatric side effects with rimonabant, the original CB1 antagonist withdrawn from the market in 2008.'
);

-- FAQ 2
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'How is Pep19 different from GLP-1 drugs and rimonabant?',
  'Pep19 differs from both in mechanism and target. GLP-1 receptor agonists (semaglutide, tirzepatide) work by stimulating GLP-1 receptors in the gut and brain to increase insulin secretion, slow gastric emptying, and signal satiety — with significant central nervous system involvement. Pep19 targets the endocannabinoid system in adipose tissue via CB1R inverse agonism, promoting fat cell thermogenesis without direct GLP-1 pathway involvement. Rimonabant also blocked CB1R but acted centrally (in the brain), causing severe psychiatric side effects. Pep19 is specifically designed to work peripherally — in fat tissue rather than the brain — which may explain why the small clinical trial showed no psychiatric or CNS adverse effects, though the sample was too small (n=24) to establish safety with confidence.'
);

-- FAQ 3
INSERT OR IGNORE INTO FAQs (question, answer) VALUES (
  'What evidence exists for Pep19, and is it available for use?',
  'The evidence for Pep19 consists of a 2017 preclinical paper in Scientific Reports (PMC5665932) establishing its mechanism in cell cultures and rats, and a 2025 early-stage clinical trial in Diabetes/Metabolism Research and Reviews (PMC12126752, n=24, 60 days) showing 17% visceral fat reduction at 5 mg. These are genuinely interesting preliminary results, but the total human evidence is a single small trial. Pep19 is not FDA-approved, not on the HHS 503A compounding list, and not commercially available through licensed pharmacies. It is a research compound only. The clinical trial''s limitations — small sample, short duration, convenience sampling, potential commercial funding bias — mean it cannot be considered confirmatory evidence. Larger, independent, longer-duration trials are needed before any therapeutic conclusions can be drawn.'
);

-- Junction table: Pep19 FAQs
INSERT OR IGNORE INTO Peptide_FAQs (peptide_id, faq_id)
SELECT p.id, f.id FROM Peptides p, FAQs f
WHERE p.slug = 'pep19'
AND f.question IN (
  'What is Pep19 and how does it work for fat loss?',
  'How is Pep19 different from GLP-1 drugs and rimonabant?',
  'What evidence exists for Pep19, and is it available for use?'
);
