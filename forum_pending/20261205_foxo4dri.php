<?php
/**
 * Forum topic creation script for FOXO4-DRI
 * Generated: 2026-12-05 by automated discovery pipeline
 * Run via WP-CLI: wp eval-file forum_pending/20261205_foxo4dri.php
 * Or apply manually via Asgaros Forum admin if WP-CLI unavailable.
 *
 * NOTE: SSH not available in remote agent. Apply manually.
 */

// Asgaros Forum REST endpoint (if available)
// POST /wp-json/asgaros-forum/v1/topics
// Otherwise falls back to wp_insert_post with Asgaros custom post type.

$topic_title   = 'New Research Thread: FOXO4-DRI — The Senolytic Peptide That Clears Zombie Cells';
$topic_content = <<<HTML
<p><strong>FOXO4-DRI</strong> is a 34-amino acid D-retro-inverso senolytic peptide that selectively eliminates senescent "zombie" cells by disrupting the FOXO4-p53 nuclear retention mechanism.</p>

<p><strong>Key evidence:</strong></p>
<ul>
  <li><strong>2017 Cell (Baar et al.):</strong> Cleared p16+ senescent cells in naturally aged and progeroid mice. Restored fitness markers (sprint distance, grip strength, fur density) and renal function.</li>
  <li><strong>2026 Frontiers in Bioengineering and Biotechnology:</strong> Improved vascular endothelial function and delayed vascular aging markers in aged mice via p53/BCL-2/Caspase-3 axis.</li>
</ul>

<p><strong>Status:</strong> Research Only — no human clinical trials as of December 2026. Cleara Biotech (Netherlands) formed to advance FOXO4-p53 axis research.</p>

<p><strong>Dossier:</strong> <a href="https://minmaxmuscle.com/peptide/foxo4-dri">minmaxmuscle.com/peptide/foxo4-dri</a></p>

<p><em>Research compounds discussed for educational purposes. Not FDA-approved for human use. Consult a healthcare provider before use.</em></p>
HTML;

// Try Asgaros REST API first
$rest_url = home_url( '/wp-json/asgaros-forum/v1/topics' );
$response = wp_remote_post( $rest_url, [
    'headers' => [
        'Content-Type'  => 'application/json',
        'Authorization' => 'Basic ' . base64_encode( defined('WP_FORUM_AUTH') ? WP_FORUM_AUTH : getenv('WP_FORUM_AUTH') ),
    ],
    'body' => wp_json_encode( [
        'title'   => $topic_title,
        'content' => $topic_content,
        'forum'   => 1,
    ] ),
    'timeout' => 15,
] );

if ( ! is_wp_error( $response ) && wp_remote_retrieve_response_code( $response ) === 201 ) {
    $body = json_decode( wp_remote_retrieve_body( $response ), true );
    echo "Forum topic created via REST API. Topic ID: " . ( $body['id'] ?? 'unknown' ) . "\n";
} else {
    // Fallback: insert as a standard post for manual conversion
    $post_id = wp_insert_post( [
        'post_title'   => $topic_title,
        'post_content' => $topic_content,
        'post_status'  => 'draft',
        'post_type'    => 'post',
        'post_author'  => 1,
        'meta_input'   => [
            '_foxo4dri_forum_pending' => '2026-12-05',
        ],
    ] );
    if ( $post_id && ! is_wp_error( $post_id ) ) {
        echo "Fallback: Draft post created (ID: $post_id). Convert to Asgaros topic manually.\n";
    } else {
        echo "ERROR: Could not create forum topic or fallback post.\n";
    }
}
