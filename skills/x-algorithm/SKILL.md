---
name: "x-algorithm"
description: "How the X For You feed ranks posts (from xAI's open-sourced algorithm) and what to change in posting practice because of it. Use when planning, reviewing or diagnosing reach of X posts."
---

# X (Twitter) Algorithm Playbook

_Source: coreyhaines31/marketingskills (skills/social/references/x-algorithm.md), part of the `social` skill. Based on xAI's open-sourced algorithm (github.com/xai-org/x-algorithm, May 2026 release: the Phoenix ranker and Grox content-understanding pipeline)._

**Sourcing note:** the release publishes the ranking *structure* (which signals are scored and how they combine) but not the weight *values* (`params.rs` is withheld). Rules are tagged **[verified]** when the mechanism is visible in the code, **[reported]** when the number comes from secondary analysis. Structure changes slowly; reported numbers age fast. If it's long after May 2026, check the repo for changes before treating numbers as current.

## How ranking works

1. Candidates come from accounts the viewer follows (Thunder) and ML-retrieved posts from the global corpus (Phoenix retrieval). You always compete for out-of-network reach.
2. Filters remove ineligible posts *before* scoring: too old, already seen or served, muted keywords, blocked/muted authors.
3. The Phoenix transformer predicts a probability for each engagement type: ~15 separate predictions, not one quality score.
4. Final score = weighted sum. Positive actions add; predicted negative actions (not interested, mute, block, report) subtract.
5. An author-diversity scorer decays repeated authors within a feed response, so your own posts compete with each other.

The model has no hand-engineered quality features; it learns from engagement histories. You optimize for the *behaviors* it predicts: staying to read, sending to a friend, following the author, joining the conversation. A well-told story produces those; the mechanics below tune distribution.

## Signals a post is scored on [verified]

| Signal | What to notice |
|---|---|
| Like | Baseline, the weakest lever |
| Reply | Conversation-starting posts earn a distinct signal |
| Repost | Public amplification |
| Quote **and** quoted-click | Two separate terms: engagement on a quote post *and* clicks to the quoted post |
| Click | Opening the post detail |
| Profile click | Its own scored action |
| Share, share via DM, share via copy link | **Three separate share signals**; private sharing is modeled explicitly |
| Video quality view | Only counts above a minimum video duration; short clips earn zero video credit |
| Dwell (two forms) | Reading time scored as a threshold and as continuous time |
| Photo expand | Tapping to enlarge an image |
| Follow author | Converting a viewer into a follower is its own signal |
| Not interested / mute / block / report | **Negative weights**, predicted and subtracted |

## The 10 rules

1. **Open with a specific claim in the first 8 words.** [reported] Dwell is scored two ways [verified]; scroll-past kills it. The hook *is* the post.
2. **Wait ~60 minutes between original posts.** [reported number; diversity decay verified] Clustered posts cannibalize each other.
3. **Name the topic in the first 10 words.** [reported] Topic-based sourcing is verified; the algorithm routes posts to topic followers only if it can tell the topic.
4. **Write for the DM-forward, not the like.** [verified structure] Test: "would someone send this to a friend?"
5. **Quote posts score twice.** [verified structure] Quoting with added insight beats plain reposting, for both parties.
6. **Write for the follow.** [verified structure] Make a stranger think "I want more of this".
7. **Make them curious enough to click your profile.** [verified structure] Profile clicks are scored; a strong bio and pinned post convert them.
8. **Name specific things.** [verified mechanism] Specificity enables topic routing, and muted-keyword filters remove posts pre-scoring: engagement-bait phrases are often muted; specific nouns ("Claude", "Stripe") rarely are.
9. **Video must clear the minimum duration, with captions.** [verified mechanism; ~8s reported] Below it, video earns no video credit. Captions serve dwell (most viewing is muted).
10. **Be present for the first 30 minutes.** [reported] Answer early replies; each is a fresh engagement event. Post when you can stay, not when a scheduler fires.

## What kills reach [verified]
- **Muted keywords**: filtered before scoring. Spammy CTA phrases and rage-bait vocabulary are widely muted.
- **Predicted negative actions**: content that pattern-matches to what people block, mute or mark "not interested" is penalized before anyone acts. Engagement bait is a modeled negative.
- **Posting bursts**: author-diversity decay (rule 2).
- **Already-seen content**: quick reposts hit the seen/served filters; space out evergreen reruns.

## Caveats
- Weights are unpublished: "shares are worth N× likes" is inference. The safe conclusion is which behaviors are scored at all, and that private shares, follows, profile clicks and dwell each matter independently.
- These mechanics are X-specific; hook-early, specificity and reply presence travel to other platforms, the rest doesn't.

## Using this
When reviewing a draft, check it against rules 1, 3, 4, 6, 8 and the reach-killers. When diagnosing a post that underperformed, check: posted in a burst? vague topic? bait phrasing? video under the threshold? author absent in the first 30 minutes?