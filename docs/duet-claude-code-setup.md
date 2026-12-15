# Using these skills in Claude Duet and Claude Code

Claude Duet and Claude Code look for skills in different places.

- **Claude Code** reads skills from a folder: `~/.claude/skills/` for all projects, or `.claude/skills/` inside one project.
- **Claude Duet** only uses skills saved to your Claude account. It doesn't see the Claude Code folders.

So a skill you want in both has to live in both places.

## Claude Code

```bash
git clone https://github.com/OxEnsooo/Vitalii.git
mkdir -p ~/.claude/skills
cp -r Vitalii/skills/x-reach ~/.claude/skills/
```

Copy as many folders as you want. Claude Code picks them up in the next session.

## Claude Duet (and the Claude apps)

1. Zip the skill folder, so the zip holds `x-reach/SKILL.md`.
2. In Claude, open Settings → Capabilities → Skills and upload the zip.
3. The skill is now on your account, so Duet, the Claude apps and the web all see it.

## Keep them in step

When you edit a skill, update both copies: the folder for Claude Code and the upload on your account.
