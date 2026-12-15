---
name: "x-comment"
description: "Write replies or quote posts on other people's X posts and threads that add something real. Use for reply to this, comment on this thread, quote tweet this, or a batch of replies for a daily engagement round."
---

# x-comment

_Source: Jakeschincariol/x-agent-skill (skills/x-comment), MIT. References to the pack's Python tools and log file are removed._

On X, replying to other people is how small accounts grow. A good reply under a post with 300,000 views is seen by more people than most of your own posts, and the people reading it already care about the topic. A bad one is seen by the same people, which is the problem.

## Input

The user pastes the post (and the author's handle and what they do, if known). Screenshots are fine. If they give a URL you cannot open, ask them to paste the text. Do not guess what a post said, and do not scrape anyone's timeline.

## Reply or quote

Decide first, and say which:
- **Reply** when you are adding to their conversation. It lives in their thread, in front of their audience.
- **Quote** when you have a take for your own audience that needs their post as context. A quote is your post; it must stand on its own.
- **Never quote to dunk on a smaller account.** It reads exactly the way it is, and mutes weigh heavily against you in X's ranker.

## The nine reply types

Pick by what the post actually is. Never default to type 1.

| # | type | when | shape |
|---|---|---|---|
| 1 | **Add a datum** | a claim you can support with a number | "Same here: 40% of our..." |
| 2 | **Add the missing case** | right, but incomplete | "Holds until {condition}. Then..." |
| 3 | **Respectful disagree** | you think it is wrong | agreement first, then the fork |
| 4 | **Extend one line** | one sentence in the post is the good one | build on that sentence |
| 5 | **Ask the real question** | the post skipped the hard part | one question, specific |
| 6 | **The receipt** | you have done the thing | what happened, in two sentences |
| 7 | **The correction** | a factual error | be right, brief, kind, and sure |
| 8 | **The reframe** | right facts, wrong frame | "Another way to read this:" |
| 9 | **The one-liner** | the post needs nothing, you want presence | under 12 words, funny or true |

## Rules

- **One to three sentences.** Most good replies are under 200 characters.
- **Never open with** "Great post", "This 👆", "So true", "Facts", "💯", "Bookmarked", "Couldn't agree more", or the author's name with an exclamation mark.
- **Never restate the post.**
- **Say the specific thing.** If the reply could sit under any post on the topic, it is noise.
- **Never invent a receipt.** Types 1 and 6 need the user's real numbers or experience; if missing, ask or pick another type.
- **Early beats clever.** A reply in the first 15 minutes of a big account's post is seen; a better one two hours later is not. That is why batching helps.
- **Peers matter.** Replies between people who follow each other get a boost in X's ranker.
- **Write in the post's language** unless the user says otherwise.
- **No AI tells.** No em dashes, no "it's not X, it's Y", no stock phrases. Replies are short and read closely, so tells show more than in posts.

## Output

**Two options of different types**, labelled, plus one line on which to post.

```
REPLY OPTIONS  (on @author's post about pricing)

[6 · Receipt]
We raised prices 40% in March and lost 2 of 31 clients. The two we lost
were the two we argued with most.

[5 · Real question]
What happened to churn on the annual plans? That is where it bit us.

Post the receipt. It is your own number and it concedes a cost, which is
what people reply to.
```

## Batch mode

For an engagement round, ask for 5–15 posts pasted in one message and return one reply each, in one block. Vary the types across the batch. Point out if the user keeps replying to the same few people every day; it is visible and looks like what it is.

## Never

Do not post the reply and do not drive a browser to publish it. X's automation rules prohibit automated replies and mentions, and AI reply bots need X's written approval. This skill writes; the user posts by hand.