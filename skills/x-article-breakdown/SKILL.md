---
name: "x-article-breakdown"
description: "Break down an X (Twitter) article from a link: what it says, how it is built, what to doubt, and how it can be useful to the user. Use when the user shares an x.com article link and asks to analyze or explain it."
---

# X article breakdown

Use when the user sends an x.com/.../status/... link to an X Article and asks to analyze it ("розбери", "про що стаття", "поясни", "яка з цього користь"). Answer in the user's language (usually Ukrainian).

## 1. Get the full text

- WebFetch on x.com is blocked by robots, so do not try it first. Open the link in the built-in browser (load the built-in-browser skill first), wait about 3 seconds, then get the page text. If the text is only a header ("Стаття / Розмова"), wait and read again.
- Note title, author handle, publish date and view count from the page.
- Images, charts and screenshots are not in the page text. If an image clearly holds key content (a list, a table, a skill set), say that it was an image and either take a screenshot to read it or state what can be inferred from the surrounding text.

## 2. Match depth to the ask

- "Про що стаття?" -> a compact summary: context, the core idea, the main sections in a few lines each, a short "how to treat it" paragraph.
- "Розбери детально / поясни" -> the full structure below.
- "Яка може бути користь" -> the full structure plus a personal usefulness section.

## 3. Full structure

1. **Opening line:** title in bold, author, date, views, and one sentence on what the article is really about (which can differ from its title).
2. **Головна ідея:** the thesis in plain words, and the problem it claims to solve.
3. **How it works / sections:** walk the article's logic in order, explaining every term a non-specialist would trip on (MCP, RAG, MOC, RPM and similar) the first time it appears. Paraphrase; never paste long passages. Keep prompts and code as short descriptions of what they do, not copies.
4. **Practical part:** setup steps, folder structures, schedules, checklists, condensed.
5. **Де варто бути уважним** (critical review). Check for:
   - signs of sponsored content: referral links, repeated "click here", an author handle at the end that does not match the account, praise of one product with no real trade-offs;
   - numbers without method (accuracy percentages, earnings tables, "10x") and optimistic assumptions in any math;
   - claims that do not hold for the user: country availability of payouts and programs (the user is in Ukraine), paid tiers hidden behind "free";
   - technical errors in configs or commands;
   - security risks (delete permissions, API keys, data sent to cloud APIs).
6. **Comparison** with earlier articles the user sent in the same conversation when they cover the same idea.
7. **Висновок:** what is worth taking from it, in two or three sentences.

## 4. Verify before stating

Run web searches for the load-bearing facts that could be wrong or stale: model specs and prices, program eligibility by country, pricing tiers, release dates. Cite what you found and end with a short Sources list.

## 5. Usefulness section (when asked)

Tie it to the user's actual projects from memory only where it changes the advice (his X accounts and their monetization goal, AI-themed account, comics account, pixel art). Give concrete ways to apply the article, and say plainly what does not apply to him and why.

## Style

- Headers and short paragraphs; bullets only where items are parallel; a table only for real comparisons.
- No hype words; no repeating the article's calls to action.
- Copyright: paraphrase, at most one short quote per source.