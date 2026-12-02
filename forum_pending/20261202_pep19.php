<?php
/**
 * MinMaxMuscle Forum Topic Creation Script — Pep19
 * Generated: 2026-12-02
 * Run via: wp-cli eval-file forum_pending/20261202_pep19.php
 * Or: php forum_pending/20261202_pep19.php (from WP root)
 *
 * Creates an Asgaros Forum discussion thread for Pep19.
 * Requires: WordPress environment loaded, Asgaros Forum active.
 */

if ( ! defined( 'ABSPATH' ) ) {
    $wp_load = dirname( __FILE__, 3 ) . '/wp-load.php';
    if ( file_exists( $wp_load ) ) {
        require_once $wp_load;
    } else {
        die( "Could not load WordPress. Run from WP root or via wp-cli.\n" );
    }
}

// Config
$forum_id    = 1; // Update to target forum ID
$post_author = 1; // Admin user ID

$title = 'New Research: Pep19 — CB1 Inverse Agonist Peptide Shows 17% Visceral Fat Loss in Early-Stage RCT';

$content = 'Adding this one to the database today — Pep19 has been around since 2017 in preclinical literature but just got its first human data published.

<strong>What is Pep19?</strong>
Pep19 (sequence: DIIADDEPLT) is a synthetic 10-amino acid peptide derived from a cyclophilin A fragment, modified to act as an inverse agonist at peripheral CB1 receptors (cannabinoid type 1 receptors in fat cells). Think rimonabant — but designed to work in adipose tissue rather than the brain.

<strong>The Clinical Trial (PMC12126752)</strong>
Published in Diabetes/Metabolism Research and Reviews. Early-stage RCT, n=24, 60 days, once-daily bedtime dosing.

Results (5 mg dose):
- 17 ± 4.7% reduction in visceral fat (DEXA, p &lt; 0.05 vs placebo)
- Lean mass: unchanged (selective fat loss)
- Sleep quality: improved in both 2 mg and 5 mg groups
- Adverse effects: none reported
- 2 mg dose: not statistically significant

<strong>Why the mechanism is interesting</strong>
Most research peptides on this site target GLP-1R, GIP receptors, amylin, growth hormone, or repair pathways. Pep19 is unique — it targets the endocannabinoid system in fat cells specifically. By blocking CB1R activity in adipocytes, it upregulates UCP1 (uncoupling protein 1) — essentially turning fat cells into little heat generators instead of storage depots. This is completely independent of the incretin/GLP-1 axis.

<strong>Key caveats</strong>
- n=24 total (~8 per group) is very small
- 60 days is short — no durability data
- Convenience sampling noted by authors
- Potential commercial funding bias
- No NHP data, no PK data
- Not FDA-approved, not on HHS 503A list

<strong>Discussion questions</strong>
1. Does the peripheral CB1 targeting really hold up? Or might some CNS penetration explain the sleep effects?
2. Would this be interesting as an add-on to GLP-1 therapy? Mechanistically they''re independent.
3. Any experience with other CB1-targeting approaches in the community?

Full dossier: https://minmaxmuscle.com/peptide/pep19

Research compounds for educational purposes only. Not for human use.';

// Try Asgaros Forum internal function or WP post fallback
if ( function_exists( 'af_add_topic' ) ) {
    $result = af_add_topic( array(
        'name'        => $title,
        'content'     => $content,
        'forum-id'    => $forum_id,
        'author-id'   => $post_author,
    ) );
    echo $result ? "Forum topic created via af_add_topic.\n" : "af_add_topic failed.\n";
} else {
    $post_data = array(
        'post_title'   => $title,
        'post_content' => $content,
        'post_status'  => 'publish',
        'post_author'  => $post_author,
        'post_type'    => post_type_exists( 'asgaros-forum' ) ? 'asgaros-forum' : 'post',
        'meta_input'   => array(
            '_mmm_forum_pending' => 'pep19',
            '_mmm_forum_date'    => '2026-12-02',
        ),
    );
    $post_id = wp_insert_post( $post_data );
    echo $post_id ? "Fallback WP post created: ID {$post_id}\n" : "Post creation failed.\n";
}
