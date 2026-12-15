---
name: "handoff"
description: "Compact the current conversation into a handoff note so a new chat can continue the work without re-explaining. Use only when the user asks for a handoff, a session summary to continue later, or to pass context to a new chat."
---

# Handoff

_Based on mattpocock/skills (skills/productivity/handoff), adapted for claude.ai: instead of a temp file, the note goes into the current Project's docs when one is attached, so the next chat can read it._

Run only when the user asks ("handoff", "збережи підсумок", "передай контекст в новий чат"). If the user names what the next session will focus on, tailor the note to that.

## What goes in the note

1. **Goal**: what we are trying to achieve, in one or two sentences.
2. **Decisions made**: each with a short reason. Only decisions the user actually made or approved.
3. **Current state**: what is done, what exists now (with links or doc paths), what is half-finished.
4. **Open questions**: what is still undecided and who decides.
5. **Next steps**: numbered, concrete, in order.
6. **Skills to use next**: name the skills the next chat should invoke and for which step.
7. **Constraints and preferences** that came up in this session and matter for the next one.

## Rules

- **No duplication.** Reference existing docs, artifacts, specs, posts and links by path or URL instead of restating them.
- **Redact** API keys, passwords, tokens, payment details and other people's private data.
- **Facts only.** Separate what the user said or decided from your own suggestions; label suggestions as such.
- **Short.** A handoff is a briefing, not a transcript. Aim for one screen.
- Write in the language the user works in.

## Where it goes

- If a Project is attached and a project-write tool is available, save it as `claude/handoffs/<YYYY-MM-DD>-<short-topic>.md` and tell the user the path.
- Otherwise output it as one copy-ready block.
- End by telling the user how to continue: in the new chat, say "прочитай handoff <path>" (or paste the block).

## In the next chat

When the user points to a handoff, read it first, confirm in two or three lines what you understood and what the next step is, then continue. Check anything time-sensitive (links, numbers, status) before relying on it.