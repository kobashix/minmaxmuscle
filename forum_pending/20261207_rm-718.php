<?php
/**
 * Forum topic creation script for RM-718
 * Generated: 2026-12-07 by automated discovery pipeline
 *
 * Apply via WP-CLI:
 *   wp eval-file forum_pending/20261207_rm-718.php
 *
 * Or via Asgaros Forum REST API (if enabled):
 *   POST /wp-json/asgaros-forum/v1/topic
 *
 * SSH not available in remote agent — apply manually.
 */

// Asgaros Forum topic data
$topic_data = [
    'title'   => 'New Research Thread: RM-718 — Rhythm Pharmaceuticals\' Next-Gen MC4R Agonist Peptide, Phase 2 Signal in Acquired Hypothalamic Obesity (August 2026)',
    'content' => '<p><strong>RM-718</strong> is Rhythm Pharmaceuticals\' next-generation once-weekly MC4R agonist peptide, following their approved setmelanotide (Imcivree). Unlike setmelanotide\'s genetic obesity indication, RM-718 targets <strong>acquired hypothalamic obesity</strong> — severe obesity caused by hypothalamic damage (craniopharyngioma, surgery, radiation).</p>

<p><strong>Phase 2 preliminary data (August 4, 2026):</strong></p>
<ul>
<li>n=7 patients with acquired hypothalamic obesity</li>
<li><strong>-11.6% mean BMI reduction at Week 16</strong></li>
<li>Rhythm: "positive efficacy signal" for acquired HO</li>
<li>Comparable magnitude to setmelanotide in Bardet-Biedl syndrome (-10.1% at 16 weeks, n=64)</li>
</ul>

<p><strong>Key design advances over setmelanotide:</strong></p>
<ul>
<li>Once-weekly dosing (vs daily setmelanotide)</li>
<li>Improved MC1R sparing — reduced hyperpigmentation risk</li>
<li>Targets non-genetic acquired HO — a larger addressable population</li>
</ul>

<p><strong>Preclinical data (ENDO 2024):</strong> All arms significantly reduced body weight and food intake vs placebo (p&lt;0.05) in Zucker obese rat model.</p>

<p><strong>Study registration:</strong> NCT06239116</p>

<p><strong>Dossier:</strong> <a href="https://minmaxmuscle.com/peptide/rm-718">minmaxmuscle.com/peptide/rm-718</a></p>

<p><strong>Caveats:</strong> Phase 2 n=7 is extremely small; no placebo comparator disclosed for this cohort; full Phase 2 dataset still being collected.</p>

<p><em>Research compounds discussed for educational purposes. Not FDA-approved for human use. Consult a healthcare provider before use.</em></p>',
    'forum_id' => 1,
    'status'   => 'publish',
];

// Attempt Asgaros Forum REST API
$rest_url = home_url('/wp-json/asgaros-forum/v1/topic');
$response = wp_remote_post($rest_url, [
    'body'    => json_encode($topic_data),
    'headers' => [
        'Content-Type'  => 'application/json',
        'Authorization' => 'Basic ' . base64_encode(getenv('WP_USER') . ':' . getenv('WP_APP_PASSWORD')),
    ],
    'timeout' => 15,
]);

if (is_wp_error($response)) {
    // Fall back to direct DB insert via Asgaros internal functions
    if (function_exists('asgaros_forum')) {
        $forum = asgaros_forum();
        // Forum topic creation via internal API if available
        echo "REST API unavailable; Asgaros internal API path not implemented in this script.\n";
        echo "Please create forum topic manually with the content above.\n";
    } else {
        echo "Asgaros Forum not active. Please create forum topic manually.\n";
    }
} else {
    $body = json_decode(wp_remote_retrieve_body($response), true);
    echo "Forum topic created. Response: " . print_r($body, true) . "\n";
}
