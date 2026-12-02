<?php
/**
 * MinMaxMuscle Forum Topic Creation Script — BRP3
 * Generated: 2026-12-02
 * Run via: wp-cli eval-file forum_pending/20261202_brp3.php
 * Or: php forum_pending/20261202_brp3.php (from WP root)
 *
 * Creates an Asgaros Forum discussion thread for BRP3.
 * Requires: WordPress environment loaded, Asgaros Forum active.
 */

if ( ! defined( 'ABSPATH' ) ) {
    // Try to load WP environment if running standalone
    $wp_load = dirname( __FILE__, 3 ) . '/wp-load.php';
    if ( file_exists( $wp_load ) ) {
        require_once $wp_load;
    } else {
        die( "Could not load WordPress. Run from WP root or via wp-cli.\n" );
    }
}

// Config
$forum_id    = 1; // Update to target forum ID (e.g. "Research & New Compounds" forum)
$post_author = 1; // Admin user ID

$title = 'New Research: BRP3 — Novel Hypothalamic Peptide Published in Cell (December 2026)';

$content = 'A new peptide just published in Cell caught my attention and warranted a dedicated thread.

<strong>What is BRP3?</strong>
BRP3 (BRINP2-derived regulatory peptide 3) is an endogenous hypothalamic peptide just published in Cell (December 2026) by researchers at the University of Copenhagen and Stanford University. It was identified as a natural signaling molecule secreted by hypothalamic neurons.

<strong>What did the study show?</strong>
In obese mice:
- ~10% body weight loss over 2 weeks
- Reduced food intake without aversive behavior (non-nausea suppression)
- Additive with semaglutide — greater weight loss when combined

<strong>Mechanism</strong>
BRP3 activates PVH (paraventricular hypothalamus) neurons through an <em>as-yet-unknown receptor</em>. This is a mechanistically distinct pathway from GLP-1R, amylin, or any other known obesity drug target. The receptor is the key missing piece — once identified, it will enable rational drug design.

<strong>Important caveats</strong>
- No human data whatsoever
- Receptor is unknown
- No company developing it, no IND filed
- Discovery-stage preclinical only
- Mouse-to-human translation is uncertain

<strong>Why it matters</strong>
The Cell publication signals a potentially new class of obesity therapeutic. The additive effect with semaglutide is particularly interesting — could this eventually underpin a new combination approach beyond the current GLP-1 + GIP/amylin paradigm?

Full research dossier: https://minmaxmuscle.com/peptide/brp3

Research compounds discussed for educational purposes only. Not for human use.';

// Try Asgaros Forum REST or direct WP post fallback
if ( function_exists( 'af_add_topic' ) ) {
    // Asgaros Forum internal function (if available)
    $result = af_add_topic( array(
        'name'        => $title,
        'content'     => $content,
        'forum-id'    => $forum_id,
        'author-id'   => $post_author,
    ) );
    echo $result ? "Forum topic created via af_add_topic.\n" : "af_add_topic failed.\n";
} else {
    // Fallback: create as WP post (asgaros-forum type if registered)
    $post_data = array(
        'post_title'   => $title,
        'post_content' => $content,
        'post_status'  => 'publish',
        'post_author'  => $post_author,
        'post_type'    => post_type_exists( 'asgaros-forum' ) ? 'asgaros-forum' : 'post',
        'meta_input'   => array(
            '_mmm_forum_pending' => 'brp3',
            '_mmm_forum_date'    => '2026-12-02',
        ),
    );
    $post_id = wp_insert_post( $post_data );
    echo $post_id ? "Fallback WP post created: ID {$post_id}\n" : "Post creation failed.\n";
}
