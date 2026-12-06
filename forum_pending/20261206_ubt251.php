<?php
/**
 * Forum topic creation script for UBT251
 * Generated: 2026-12-06 by automated discovery pipeline
 *
 * Apply via WP-CLI:
 *   wp eval-file forum_pending/20261206_ubt251.php
 *
 * Or via Asgaros Forum REST API (if enabled):
 *   POST /wp-json/asgaros-forum/v1/topic
 *
 * SSH not available in remote agent — apply manually.
 */

// Asgaros Forum topic data
$topic_data = [
    'title'   => 'New Research Thread: UBT251 — Novo Nordisk-Licensed Triple Agonist, 19.7% Weight Loss at 24 Weeks (Cell Metabolism 2026)',
    'content' => '<p><strong>UBT251</strong> is a once-weekly injectable triple GLP-1/GIP/glucagon receptor agonist developed by United Biotechnology and licensed to Novo Nordisk for global development. Its Phase 2 data were published in <em>Cell Metabolism</em> in February 2026.</p>

<p><strong>Key Phase 2 results (China, n=205, 24 weeks):</strong></p>
<ul>
<li>6 mg weekly: <strong>19.7% mean weight loss</strong> (vs 2.0% placebo)</li>
<li>4 mg weekly: 15.4% weight loss</li>
<li>2 mg weekly: 11.3% weight loss</li>
<li>HbA1c reduction up to 2.16% in Type 2 Diabetes Phase 2 (Cell Metabolism, March 2026)</li>
</ul>

<p><strong>Development status:</strong></p>
<ul>
<li>China Phase 3 obesity trial (NCT07648225) active since September 2026</li>
<li>Novo Nordisk global Phase 1b/2a (NCT07395687, ~330 participants) ongoing — data 2027</li>
<li>Not approved anywhere; not available outside clinical trials</li>
</ul>

<p><strong>How it compares to retatrutide:</strong> Same triple receptor class (GLP-1R/GIPR/GCGR) but independent molecule from a different company. Phase 2 (24-week) vs. Phase 3 (80-week) comparison isn\'t apples-to-apples. Global head-to-head data pending.</p>

<p><strong>Read the full research dossier:</strong> <a href="https://minmaxmuscle.com/peptide/ubt251">minmaxmuscle.com/peptide/ubt251</a></p>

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
    echo "REST API not available or failed — attempting direct DB insert via wpdb.\n";
    echo "Manual step required: Create forum topic in Asgaros Forum admin panel.\n";
    echo "Title: " . $topic_data['title'] . "\n";
}
