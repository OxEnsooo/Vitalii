---
name: "x-repurpose"
description: "Turn one long asset (an X article, video, podcast, newsletter, blog post or transcript) into a week of standalone X posts and one thread. Use for repurpose this, turn this into tweets, or a long piece the user wants on X."
---

# x-repurpose

_Source: Jakeschincariol/x-agent-skill (skills/x-repurpose), MIT. The original assigns numbered formulas from the pack's hooks.json; that file is not bundled, so each extract is labelled by the kind of opening it supports instead._

One good long asset holds five to eight X posts and a thread. Most people post one link to it and throw the rest away.

## Input

A transcript, article (including the user's own X Article), newsletter, script, or call summary. If the user gives a URL you can't read, ask them to paste the text. Read the whole thing before extracting anything.

## Extract, do not summarise

A summary is not a post. Pull out the things that stand alone:

| pull | what it is | becomes |
|---|---|---|
| **Claims** | every sentence that would start an argument | a contrarian post or a one-liner |
| **Numbers** | every figure, cost, duration, percentage | a number-led post |
| **Stories** | a person, a scene, a cost | a cost/confession post or a short thread |
| **Mechanisms** | "the way this works is..." | a thread, one step per post |
| **Mistakes** | anything that went wrong | a regret / lesson post |
| **Lines** | a sentence already quotable as-is | a post on its own, nearly verbatim |

List what you found, with counts, before writing anything. If the asset yields fewer than four items, it is thin, and posts squeezed from it will be thin too. Say so.

If the source is someone else's work, never reuse its wording; rewrite fully and credit the source where appropriate.

## Then build the week

Each extract becomes one post, and each must stand completely alone. The reader has not seen the source and never will. Never write "as I said in my latest video". The post is the thing.

- Vary the opening shape across the week. Six posts from one source in the same shape reads as a content mill.
- The strongest claim goes first in the week. The mechanism becomes the thread, midweek.
- The link to the original goes in a reply under a post or the thread's last post, if anywhere, not in the post body.
- If the source is the user's own X Article, posts can quote the article so readers land on it.
- From a LinkedIn-style long post: cut to the one line that carries it.

## Output

```
SOURCE: "Why we killed discovery calls" (18 min, 3,400 words)

FOUND  4 claims, 6 numbers, 2 stories, 3 mechanisms, 1 mistake, 5 lines

WEEK
MON  Contrarian    Discovery calls are a tax you pay for a bad website.
TUE  Number        We got 6 hours a week back by deleting one calendar link.
WED  THREAD        The 4-question form that replaced the call, one question per post.
THU  One-liner     Nobody books a call to learn your price.
FRI  Cost          $9,000 of pipeline, lost to a "quick call" that never happened.

Say "write Monday" and I will draft it.
```

Then draft on request, one at a time, with no AI tells. Do not dump six finished posts at once: they will all sound the same, and the user will edit none of them.