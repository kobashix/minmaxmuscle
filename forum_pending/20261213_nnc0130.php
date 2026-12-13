<?php
/**
 * MinMaxMuscle Forum Topic — NNC0130
 * Generated: 2026-12-13 (automated daily discovery run)
 *
 * This file stages an Asgaros Forum discussion thread for NNC0130.
 * To deploy: load in WordPress environment with Asgaros Forum active,
 * or insert directly via MySQL if WP REST API is unavailable.
 *
 * IMPORTANT: Run only once. Check forum for existing NNC0130 thread first.
 * Required: wp_asgaros_forum_posts, wp_asgaros_forum_topics tables.
 */

// Forum configuration
$forum_id = 1; // Default main forum — adjust to correct Asgaros forum ID
$user_id  = 1; // Admin/bot user ID for the post author

$topic_title   = 'Research Thread: NNC0130 — Novo Nordisk\'s Oral & Subcutaneous Dual GLP-1/GIP Peptide [Phase 1 Published Nov 2026]';
$topic_content = <<<POST
<strong>NNC0130 — Dual GLP-1R/GIPR Fatty-Acylated Peptide Agonist (Novo Nordisk)</strong>

Novo Nordisk just published full Phase 1 data for NNC0130 in <em>Molecular Metabolism</em> (November 2026, PubMed: 42977258). This one is interesting because it's both an oral AND subcutaneous GLP-1/GIP dual agonist from a single molecular scaffold.

<strong>Key highlights from the Phase 1 paper:</strong>
<ul>
  <li>Subcutaneous MAD: 9% placebo-corrected weight loss at 12 weeks, 12% at 15 weeks (doses 0.3–3.0 mg daily)</li>
  <li>cAMP-biased GLP-1R signaling (reduced β-arrestin vs native GLP-1) — theoretically less receptor desensitization</li>
  <li>In vitro potency: matched semaglutide at GLP-1R, matched tirzepatide at GIPR</li>
  <li>Human half-life: 76–89 hours (supports once-daily oral or potentially once-weekly subcutaneous)</li>
  <li>Oral results: modest due to low bioavailability of acylated peptides — but peer-reviewed data documenting why oral dual agonists are hard</li>
  <li>Compatible with semi-recombinant manufacturing</li>
</ul>

Novo Nordisk advanced it into Phase 2 development based on the subcutaneous data.

<strong>Discussion questions:</strong>
<ol>
  <li>The cAMP bias (reduced β-arrestin) is a pharmacological feature not often highlighted for GLP-1 agonists. Does this matter clinically? Could it help with long-term receptor responsiveness?</li>
  <li>The oral data confirmed what many suspected — acylated peptide dual agonists face a bigger oral bioavailability wall than semaglutide. Does NNC0130 effectively close the door on oral dual agonist peptides without a new permeation enhancer strategy?</li>
  <li>Novo Nordisk developing a GLP-1/GIP dual agonist that isn't semaglutide-based is notable. Does NNC0130 represent a hedge against tirzepatide in the Phase 3 pipeline, or is this a parallel track to explore the oral obesity peptide ceiling?</li>
</ol>

Full research dossier: https://minmaxmuscle.com/peptide/nnc0130

<em>Research compounds discussed for educational purposes. Not FDA-approved for human use. Consult a healthcare provider before use.</em>
POST;

global $wpdb;

// Insert topic
$wpdb->insert(
    $wpdb->prefix . 'asgaros_forum_topics',
    [
        'forum_id'    => $forum_id,
        'author_id'   => $user_id,
        'name'        => $topic_title,
        'date'        => current_time('mysql'),
        'approved'    => 1,
        'views'       => 0,
        'stickiness'  => 0,
        'closed'      => 0,
    ]
);
$topic_id = $wpdb->insert_id;

if ( $topic_id ) {
    // Insert first post
    $wpdb->insert(
        $wpdb->prefix . 'asgaros_forum_posts',
        [
            'topic_id'  => $topic_id,
            'author_id' => $user_id,
            'content'   => $topic_content,
            'date'      => current_time('mysql'),
            'approved'  => 1,
        ]
    );
    echo "Forum topic created: ID $topic_id\n";
    echo "Post URL: [your-forum-url]/topic/research-thread-nnc0130\n";
} else {
    echo "ERROR: Failed to insert topic.\n";
}
