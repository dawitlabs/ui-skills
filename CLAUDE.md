# UI Skills Repo

This repo contains Claude Code skills for UI/UX work. Each skill is a `SKILL.md` file in `skills/<name>/`.

## Structure

- `skills/` — one directory per skill, containing `SKILL.md` + companion reference files
- `scripts/install.sh` — copies skills into `~/.claude/skills/`
- `docs/adr/` — architectural decisions about the skill system itself

## Adding a skill

1. Create `skills/<name>/SKILL.md`
2. Add a companion reference file if the skill has deep domain knowledge (`WCAG.md`, `COLOR-THEORY.md`, etc.)
3. Add the skill to the table in `README.md`
4. Update `scripts/install.sh` if the skill needs special handling

## Skill file format

Every `SKILL.md` starts with frontmatter:

```yaml
---
name: skill-name
description: One sentence — what the skill does and when to invoke it.
---
```

The body is a protocol: numbered phases, bash commands, checklists. Claude follows it literally.

## Design principles

- One skill per failure mode — don't combine concerns
- Every skill takes before/after screenshots (Playwright)
- Every skill reads `DESIGN-BRIEF.md` if it exists
- Scripts write to `/tmp/<skill-name>/` — never to the project
- Scripts always live in the **project root** (needs `node_modules`)
- `networkidle` → `domcontentloaded` fallback for all `page.goto()` calls
- Mobile viewport (375×812) checked alongside desktop (1280×900)

## Domain docs

Single-context repo. `CONTEXT.md` at the root defines skill system terminology. `docs/adr/` records decisions about the skill system design.
