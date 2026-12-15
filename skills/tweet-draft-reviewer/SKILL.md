---
name: "tweet-draft-reviewer"
description: "Review a tweet/X post draft against 8 voice rules: score 1-10, rule-by-rule breakdown, and a rewrite if it scores below 7. Use when asked to check, score or review a post draft."
---

# Tweet Draft Reviewer

_Source: BrianRWagner/ai-marketing-skills (tweet-draft-reviewer). Folder-scan mode from the original (Claude Code + bash) is removed; paste drafts directly._

Paste a tweet draft and get a score out of 10, a rule-by-rule breakdown, and a rewrite if the score is below 7.

## Mode

Detect from context or ask: *"Just a score, full review, or full review with alternate versions?"*

| Mode | What you get | Best for |
|------|-------------|----------|
| `quick` | Score out of 10, the single weakest rule, and a one-line fix | Last check before posting |
| `standard` | Score, all 8 rules broken down, and a rewrite if it scores below 7 | Any draft you care about |
| `deep` | Full review plus 3 rewrites with different hooks, and a note on which rule is broken most often across the batch | Batch reviews, tuning voice over time |

**Default: `standard`.** Use `quick` if they say "just score it." Use `deep` for several drafts at once or when they ask for options.

If no draft is provided, ask: "Paste your tweet draft here."

---

## The 8 Rules

Apply all 8 rules. For each, record ✅ PASS or ❌ FAIL with a one-line reason.

**Rule 1: No "I" opener**
- FAIL: First word is exactly `I` (standalone, not "In", "It", "If")
- PASS: Anything else

**Rule 2: Strong opener**
- FAIL: First sentence ends with `?` OR starts with "Have you", "Do you", "Are you", "What if", "What would"
- PASS: Declarative statement, specific number/fact, named scenario, or emotional setup

**Rule 3: No AI tells**
- FAIL: Contains any of: `delve`, `certainly`, `game-changing`, `game changer`, `it's worth noting`, `invaluable`, `unleash`, `revolutionize`, `transformative`
- PASS: None detected

**Rule 4: No generic closers**
- FAIL: Ends with (or contains near the end): `what do you think`, `drop a comment`, `thoughts?`, `let me know in the comments`, `agree?`, `sound familiar?`
- PASS: Ends with a statement, directive, punchline, or thread hook

**Rule 5: Specificity test**
- FAIL: Vague language without specifics ("it changed how I work", "massive results", "so much better"): no numbers, names, or concrete outcomes
- PASS: At least one specific: a number, timeframe, named tool, or concrete result

**Rule 6: Character count**
- PASS: 280 characters or fewer
- THREAD / LONG-POST PASS: Over 280 chars BUT clearly structured (numbered 1/, 2/, 3/ or short separated paragraphs), or the user says it's a long-form post for a Premium account
- FAIL: Over 280 chars as one unstructured block

**Rule 7: Single point**
- FAIL: 3+ distinct unrelated claims with no clear through-line
- PASS: One core idea, even if supported by 2–3 details

**Rule 8: Punchy rhythm**
- FAIL: Any sentence over 20 words OR preamble like "I've been thinking a lot about..." / "Something I've noticed recently is..."
- PASS: Short sentences, no preamble, gets to the point by line 2 at latest

---

## Output

```
TWEET REVIEW
────────────

Score: X/10

Rule-by-Rule:
1. ✅/❌ No "I" opener — [reason]
2. ✅/❌ Strong opener — [reason]
3. ✅/❌ No AI tells — [reason]
4. ✅/❌ No generic closers — [reason]
5. ✅/❌ Specificity — [reason]
6. ✅/❌ Character count — [reason + actual count]
7. ✅/❌ Single point — [reason]
8. ✅/❌ Punchy rhythm — [reason]

────────────
```

**Scoring (passes → score):** 8→10, 7→9, 6→8, 5→6, 4→5, 3→4, 2→3, 1→1, 0→0.

**If score ≥ 7:** "→ Ready to post."

**If score < 7:** add
```
Suggested Rewrite:

[rewritten tweet that fixes all failing rules]
```

---

## Self-Critique (before delivering)

1. **All 8 rules evaluated.** There must be exactly 8 rule lines.
2. **Score matches pass count.** Count the ✅ marks and check against the table.
3. **Rewrite quality.** Check the rewrite against all 8 rules. If it would score below 7 itself, rewrite again.
4. **Reason quality.** Each result needs a specific reason. "Too vague" is not enough; say what is vague.

---

## Example

**Input:**
```
I've been thinking a lot about how AI is really changing the way founders
approach content creation and productivity, and I think it's worth noting
that the teams who figure out async AI workflows are going to have a
massive advantage. What do you think about this?
```

**Output:** Score 2/10. Fails: "I" opener ("I've"), weak opener (slow setup), AI tell ("it's worth noting"), generic closer ("What do you think about this?"), vague ("massive advantage"), run-on preamble. Passes: character count (248), single point.

**Suggested Rewrite:**
```
Founders who post daily have agents drafting at 2am.

Research done. Drafts queued. By 7am they review output instead of creating it.

Async AI ops is the new early-morning routine.
```

## Batch output

For several drafts, output one review block per draft, then:
```
BATCH SUMMARY
Reviewed: N drafts
Ready to post (≥7): X
Need rewrite (<7): Y
```