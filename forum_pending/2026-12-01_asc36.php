<?php
/**
 * MinMaxMuscle Forum Topic: ASC36 Research Discussion
 * Generated: 2026-12-01 (automated daily discovery run)
 *
 * This file creates a discussion thread in the appropriate Asgaros Forum board
 * when SSH access to the blog server becomes available, or can be run via
 * WP-CLI: wp eval-file forum_pending/2026-12-01_asc36.php
 *
 * Fallback: Post manually via WordPress admin panel > Asgaros Forum > New Topic
 * Board: "Metabolic Peptides" (or "Obesity & GLP-1 Research" if available)
 */

// Guard: only run in WordPress context
if ( ! defined( 'ABSPATH' ) ) {
    die( 'Run via WP-CLI: wp eval-file ' . __FILE__ );
}

$topic_title = 'ASC36: First Oral Amylin Peptide Hits Phase 1 — Research Discussion';

$topic_content = '<p><strong>ASC36</strong> (Ascletis Pharma) is the first oral amylin receptor peptide agonist to enter US clinical trials, beginning a Phase 1 SAD/MAD study in September 2026. This thread is for sharing research updates, preclinical data discussion, and pipeline tracking for ASC36 and the related oral quadruple agonist ASC36_37o FDC.</p>

<p><strong>Key facts:</strong></p>
<ul>
<li>Target: Amylin receptor (calcitonin receptor + RAMP complex) — distinct from GLP-1R/GIPR/GCGR</li>
<li>Delivery: Oral tablet using POTENT (Peptide Oral Transport ENhancement Technology)</li>
<li>NHP bioavailability: 6–8% absolute at steady state; half-life 116–167 hours</li>
<li>NHP weight loss: up to 13.2% reduction in 7 days once-daily dosing</li>
<li>Phase 1: 86 participants, SAD/MAD, US, initiated September 2026</li>
<li>Companion product: ASC36_37o FDC (oral amylin+GLP-1R+GIPR+GCGR quadruple agonist) — IND submitted Nov 17, 2026</li>
<li>Human PK data expected: end of 2026 (company guidance)</li>
</ul>

<p>Full research dossier: <a href="https://minmaxmuscle.com/peptide/asc36">minmaxmuscle.com/peptide/asc36</a></p>

<p><em>Research compounds discussed for educational purposes. Not FDA-approved for human use. Consult a healthcare provider before use.</em></p>';

// Attempt to post via Asgaros Forum API if available
if ( function_exists( 'asgarosforum' ) || class_exists( 'asgarosforum' ) ) {
    global $asgarosforum;
    // Board ID for metabolic/weight loss topics — update this ID to match the live forum
    $board_id = 3; // placeholder; verify via SELECT id FROM wp_forums_boards WHERE name LIKE '%metabolic%'

    $topic_data = array(
        'name'    => $topic_title,
        'content' => $topic_content,
        'board'   => $board_id,
        'author'  => 1, // admin user ID
    );

    // Asgaros uses add_topic() — method name may vary by version
    if ( method_exists( $asgarosforum, 'add_topic' ) ) {
        $result = $asgarosforum->add_topic( $topic_data );
        echo "Forum topic created. Result: " . print_r( $result, true ) . "\n";
    } else {
        echo "Asgaros add_topic() method not found. Post manually.\n";
        echo "Title: " . $topic_title . "\n";
        echo "Content: " . $topic_content . "\n";
    }
} else {
    echo "Asgaros Forum plugin not detected in this WordPress instance.\n";
    echo "Post this topic manually:\n";
    echo "Title: " . $topic_title . "\n";
    echo "Board: Metabolic Peptides\n";
}
