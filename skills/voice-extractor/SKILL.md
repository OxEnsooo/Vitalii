---
name: "voice-extractor"
description: "Extract and document someone's authentic writing voice from samples into a Voice Guide. Use when someone wants a voice guide, to capture their writing DNA, or to make AI write in their style."
---

# Voice Extractor

_Source: BrianRWagner/ai-marketing-skills (voice-extractor)._

AI-generated content all sounds the same. The fix is teaching the AI how the person actually communicates. This skill extracts their communication DNA from writing samples and produces a Voice Guide: documented, tested, and ready to use.

---

## Mode

Detect from context or ask: *"Quick voice snapshot, full Voice Guide, or full guide with examples?"*

| Mode | What you get | Best for |
|------|-------------|----------|
| `quick` | Top 5 voice characteristics + 3 do/don't rules | Fast style reference, single piece |
| `standard` | Full Voice Guide: tone, vocabulary, rhythm, structure | AI training, ghostwriting, brand documentation |
| `deep` | Full Voice Guide + 10 sample rewrites + writing rules checklist + AI training examples | Onboarding writers, building a brand voice system |

**Default: `standard`.**

---

## Context Loading Gates

**Before extracting, collect:**
- [ ] **Writing samples**: minimum 3 samples OR 500 total words
- [ ] **Purpose of voice guide**: AI training? Ghostwriter onboarding? Team alignment?
- [ ] **Confidence zones**: topics where they want to sound more/less authoritative?
- [ ] **Known anti-patterns**: words or phrases they already want to avoid?

**Sample priority (most → least authentic):**
1. Casual Slack or email (raw, unedited voice)
2. Podcast or call transcript
3. Social posts or articles
4. Website copy (often edited, less authentic)

**Minimum sample gate:** If samples total under 500 words, stop:
> "These samples are too short to extract reliable patterns. Please add 2-3 more: emails, messages, or transcripts work best. The messier and more casual, the better."

Do not attempt full extraction from under 500 words. Offer quick mode instead.

---

## Phase 1: Sample Quality Assessment

1. **Authenticity:** polished contexts (website, press) or raw ones (chat, email)? More polish = less authentic voice.
2. **Variety:** do samples cover different contexts? Single-context samples produce single-dimension guides.
3. **Exclusion check:** flag patterns that are NOT the authentic voice: platform formatting tics, typos, borrowed quotes, unusually formal writing.
4. **Size adequacy:** enough for full mode, or quick mode?

Output: "I have [X samples / Y words]. Quality: [high/medium, why]. I'll use [full/quick] mode. Excluding: [patterns and why]."

## Phase 2: Core Energy Extraction

- **Role:** Teacher / Challenger / Cheerleader / Straight-shooter
- **Default energy:** Calm authority / High enthusiasm / Understated confidence
- **Recurring themes:** topics that appear unprompted across samples

## Phase 3: Phrase Extraction

Scan all samples and quote exact examples of:
- **Transition phrases** (how they shift topics)
- **Emphasis phrases** (how they land a point)
- **Closers** (how they wrap up)

## Phase 4: Confidence Zone Mapping

| Zone | Description | Language Markers |
|---|---|---|
| Full authority | Expert topics | No hedging, definitive statements |
| Earned perspective | Experience but not mastery | "In my experience...", "What I've found..." |
| Active exploration | Learning now | "I'm testing this...", "What I'm seeing..." |

Map their stated expertise areas to each zone.

## Phase 5: Anti-Pattern Documentation

What they'd NEVER say: words that feel wrong, phrases that make them cringe, tones they avoid, jargon they hate. Source from sample evidence where possible: "You never used [word] across [X samples]."

## Phase 6: Validation Test (REQUIRED)

Generate 2 test sentences on the same topic:
- **Version A** in the extracted voice
- **Version B** in a contrasting wrong voice

Ask: "Does Version A actually sound like you when you're not overthinking it? What feels off?"

## Quick Mode

1. Read 3 samples fast
2. Pull 10 signature phrases
3. Note 3 things they'd never say
4. Write 1 sentence describing their energy

## Phase 7: Self-Critique (REQUIRED)

- [ ] Are the extracted phrases actually from the samples, or inferred?
- [ ] Does the anti-pattern list name specific words/phrases, not vague categories?
- [ ] Do the validation sentences show a real difference?
- [ ] Is the confidence mapping specific to named topics?
- [ ] Could a ghostwriter use this guide without follow-up questions?

Flag any gaps explicitly.

---

## Output Structure

```markdown
## Voice Guide: [Name] — [Date]

### Sample Assessment
- Samples: [count, types]
- Total words: [count]
- Quality: [high/medium — reason]
- Mode: [quick/full]
- Excluded: [patterns + why]

### Core Energy
- Role:
- Default energy:
- Recurring themes:

### Signature Phrases
**Transitions:** "[Phrase]" (source)
**Emphasis:** "[Phrase]" (source)
**Closers:** "[Phrase]"

### Structural Patterns
- How they open:
- How they build (paragraph length, lists, rhythm):
- How they close:

### Confidence Calibration
**Full authority:** topics + example sentence
**Earned perspective:** topics + example sentence
**Active exploration:** topics + example sentence

### Anti-Patterns (Never Use)
- [Word/phrase] — why: [evidence]

### Validation Test
**This sounds like you:** "[Version A]"
**This doesn't:** "[Version B]"

### Self-Critique Notes
[Gaps, things to validate]

### AI Prompt Block
Write as [NAME] — [one-sentence energy].
Core patterns: [3 signature phrases]
Never use: [banned words]
Always: [key habit]
Confidence: expert [list] / experienced [list] / exploring [list]
```