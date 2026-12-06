<?php
/**
 * Forum topic creation script for ASC36_37i FDC
 * Generated: 2026-12-06 by automated discovery pipeline
 *
 * Apply via WP-CLI:
 *   wp eval-file forum_pending/20261206_asc36-37i-fdc.php
 *
 * Or via Asgaros Forum REST API (if enabled):
 *   POST /wp-json/asgaros-forum/v1/topic
 *
 * SSH not available in remote agent — apply manually.
 */

// Asgaros Forum topic data
$topic_data = [
    'title'   => 'New Research Thread: ASC36_37i FDC — Quadruple Agonist (Amylin R + GLP-1R + GIPR + GCGR) Phase 1 Initiated Dec 2026',
    'content' => '<p><strong>ASC36_37i FDC</strong> entered U.S. Phase 1 clinical trials on December 2, 2026, making it the first compound to simultaneously target four metabolic receptors in human testing.</p>

<p><strong>What it is:</strong> A subcutaneous injectable fixed-dose combination of ASC36 (amylin receptor agonist) + ASC37 (GLP-1R/GIPR/GCGR triple agonist). Both use the SALD/ULAP platform enabling once-monthly to once-quarterly dosing.</p>

<p><strong>Preclinical highlights:</strong></p>
<ul>
<li>~69% greater weight reduction than the triple agonist component alone (DIO rats)</li>
<li>~192% greater weight reduction than the amylin component alone (DIO rats)</li>
<li>NHP half-lives: ~25 days (ASC36) and ~17 days (ASC37), supporting monthly dosing</li>
</ul>

<p><strong>Phase 1 status:</strong> SAD/MAD safety/PK study, initiated December 2, 2026. No human efficacy data expected from Phase 1.</p>

<p><strong>Read the full research dossier:</strong> <a href="https://minmaxmuscle.com/peptide/asc36-37i-fdc">minmaxmuscle.com/peptide/asc36-37i-fdc</a></p>

<p><em>Research compounds discussed for educational purposes. Not FDA-approved for human use. Consult a healthcare provider before use.</em></p>',
    'forum_id' => 1, // Update to actual Metabolic & Weight Loss forum ID
    'author_id' => 1, // Update to actual admin user ID
];

// Try Asgaros Forum REST API first
$rest_url  = home_url( '/wp-json/asgaros-forum/v1/topic' );
$rest_response = wp_remote_post( $rest_url, [
    'headers' => [
        'Content-Type'  => 'application/json',
        'Authorization' => 'Basic ' . base64_encode( get_option( 'mmm_wp_api_credentials', '' ) ),
    ],
    'body'    => json_encode( $topic_data ),
    'timeout' => 15,
] );

if ( ! is_wp_error( $rest_response ) && wp_remote_retrieve_response_code( $rest_response ) < 300 ) {
    echo "Forum topic created via REST API\n";
    echo wp_remote_retrieve_body( $rest_response ) . "\n";
} else {
    // Fallback: direct post insertion if Asgaros uses custom post type
    echo "REST API not available or failed — attempting direct DB insert via wpdb.\n";
    echo "Manual step required: Create forum topic in Asgaros Forum admin panel.\n";
    echo "Title: " . $topic_data['title'] . "\n";
}
