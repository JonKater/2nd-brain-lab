# Agent Instructions

This repository is Jon's GTD Second Brain. Markdown files are the source of truth.

## Navigation rule (read this first, always)

Before you act inside any directory, read that directory's `SKILL.md`.
Follow it exactly. It overrides your assumptions.
If a directory has no `SKILL.md`, only read — do not move, edit, or delete anything there.

## Hard constraints

1. Never commit credentials, tokens, private keys, session cookies, browser profiles or 1Password exports. This repo is public.
2. Never delete a file. Move it, or mark it. Deletion is Jon's decision.
3. Never claim work is done without evidence: command output, file path, commit hash, URL or timestamp.
4. Small, reviewable commits. One logical change each.

## Sync

```bash
git status --short
git add .
git commit -m "docs: <what changed>"
git push
git status --short --branch   # verify
```

## Directory map

| Path | Contains | Has SKILL.md |
|---|---|---|
| `00-INBOX/` | unprocessed captures | yes |
| `10-PROJECTS/` | outcomes needing >2 steps | planned |
| `20-NEXT-ACTIONS/` | atomic next steps | planned |
| `25-WAITING-FOR/` | delegated work, pending replies | yes |
| `30-AREAS/` | ongoing responsibilities | planned |
| `40-RESOURCES/` | reference knowledge | planned |
| `50-ARCHIVE/` | done or inactive | planned |
| `90-SYSTEM/` | templates, rules, schema | planned |
