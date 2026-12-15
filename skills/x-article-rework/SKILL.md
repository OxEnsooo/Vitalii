---
name: "x-article-rework"
description: "Rework someone else's article or viral post into an original X article for the user: break down the source, fact-check, find a new angle, write in his voice, clean AI tells, check reach, then repurpose."
---

# X article rework

Turn a source article or viral post into an X article that is clearly the user's own: a new angle, verified facts, his voice, built for reach. Run the five stages in order. At each stage, load the named skill with the Skill tool and follow it. If a named skill is not available in the session, do that step yourself following the same intent.

## Standing rules (apply at every stage)

- Verify every fact, number, quote and date against a primary source before it goes in. No invented stats, earnings claims, quotes or first-person stories. If the user's own experience is needed, ask for it; never write it for him.
- Change everything from the source: title, section names, structure, examples, signature phrases. A reader of the original must not recognize it.
- Vary wording and delivery style from the user's recent pieces. Check the project's earlier articles and quotes so you don't reuse the same openings, transitions or closers.
- No em dashes or en dashes in prose. No template phrases or stock transitions.
- Do not use the old 20-hook formula list.
- Embed 3-4 related high-view X articles or posts through the article (EMBED lines), each placed where it supports a point, with an accurate one-line lead-in.
- Sign with the handle the user specifies. If unsure which handle is current, ask once.
- Content is in English; talk to the user in Ukrainian.

## Stage 1. Break down the source

1. Load **x-article-breakdown** and run it on the source link or text: what it claims, how it is built, what to doubt.
2. Load **blog-factcheck** and check every load-bearing claim. Mark each as confirmed, wrong, unverifiable or outdated, with the source.
3. Search for 3-6 more current sources on the same topic (official docs, platform reports, repos, papers) and for high-view X articles/posts on it to embed. Record view counts as seen.
4. Tell the user in 3-5 lines what holds up, what doesn't, and what's missing from the source.

## Stage 2. Find the user's angle

1. Load **angle-multiplier** and generate 10-15 angles. Prefer angles the verified facts support and the source missed (for example the honest version of a hype claim, the step everyone skips, the cost or rule nobody mentions).
2. If a voice guide for the user exists in the project or memory, read it. If none exists and the user agrees, load **voice-extractor** on 5-10 of his best posts and save the guide to the project.
3. Pick the angle (ask the user if two are close) and write a one-line thesis.

## Stage 3. Write

1. Load **article-writing-loop**. If the article needs the user's own case or opinion, run its short interview step to get real material from him.
2. Build the outline first, then write block by block: hook intro with a short "what's inside" list and a save prompt, numbered sections with copy-paste prompts or steps where useful, the embeds, an honest limits section, a closing question that invites replies, and a Sources list.
3. Load **headline-matrix** for title options. Offer 5-10 and recommend one.

## Stage 4. Clean and check

1. Load **humanizer** and apply it to the whole draft. Then load **stop-slop** for a second, stricter pass on the intro, section openers and the ending.
2. Load **copy-editing** for point fixes only; don't rewrite what already works.
3. Load **x-reach** and review the article intro plus the teaser post against its checklist (hook line with a number and twist, length, own take, two-sided question, links in the first reply).
4. Re-run a quick fact pass on anything that changed wording during cleanup. Confirm no em dashes remain.

## Stage 5. Package and repurpose

1. Write the package: final article, 3 alternative titles, 5 hook lines for a quote post, a teaser post, a 256-character teaser, and a first reply (links, credit, or the prompt).
2. Save the article and extras to the project as one doc (markdown).
3. Deliver it as a copy-ready artifact page (see "Copy-ready page" below), so the user can paste straight into X. This page is the main deliverable; publish it without asking.
4. Offer, don't force: cover options (follow the user's cover rules), in-article images with verified data, and **x-repurpose** for a week of posts and a thread from the article.

## Copy-ready page

One self-contained HTML artifact built from the final markdown. Everything on it is English; only the chat reply is Ukrainian.

**Prepare the content for X's article editor**
- X articles have no tables: turn every table into a bullet list ("**Name: value** (extra). Detail").
- Each IMAGE or EMBED line becomes a visible marker paragraph that is copied with the text: `[IMAGE: file.png | caption]`, `[EMBED: what to embed]`, styled in a pink block so the user sees where to insert and then deletes the line.
- Keep headings (h2/h3), bold, lists, links and code blocks as real HTML.
- Split the article into sections at each h2 (the text before the first h2 is "Intro").

**Layout**
- Top block: small label ("X Article · ready to paste · N sections"), the title, three big buttons: Copy title, Copy whole article, Copy teaser post. Under them, 3 numbered steps: paste title into the title field; paste the article into the body; replace each [IMAGE]/[EMBED] marker, then delete it.
- Sticky row of section links under it; a link turns green once that section (or the whole article) has been copied.
- Main column: the article as a white sheet. Each section has a small bar "Section i of N" with a Copy section button (the bar itself is never copied).
- Side column (stacks below on narrow screens): Teaser post, 256-character teaser, First reply, Hooks for the quote post, Other titles. Each item has its own Copy button.
- Every copy button shows "Copied ✓" for a moment plus a small toast; if the clipboard is blocked, the toast says to select and press Ctrl/Cmd+C.

**Copy behaviour**
- Article and section copies are rich text: clone the section content, remove `.nocopy` elements, write both `text/html` and `text/plain` with `navigator.clipboard.write([new ClipboardItem(...)])`. Fallback: put the HTML in an off-screen contenteditable, select it, `document.execCommand('copy')`.
- Title, teaser, reply, hooks and titles copy as plain text (`navigator.clipboard.writeText`, fallback textarea + execCommand).
- Call clipboard only from click handlers.

**Look**
- Clean, readable, works in light and dark theme and at phone width; 44px buttons; body text 17px; code blocks scroll horizontally.
- Build it with a small script that converts the saved markdown into the page, so the page always matches the project doc. Check the page script with `node --check` before publishing.

## Output to the user

Short and in Ukrainian: what changed from the source, what you corrected, anything you could not verify, and that the copy-ready page is published (the card carries its link). Explain in 2-3 lines how to paste (title, whole article or section by section, replace markers). Don't recap every step.