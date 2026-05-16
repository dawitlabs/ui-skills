# UI Skills for Claude Code

A set of composable UI/UX skills for Claude Code. Each skill solves one specific design failure mode — nothing more.

Inspired by [mattpocock/skills](https://github.com/mattpocock/skills).

---

## Why these skills exist

### Problem 1: UI work starts without a shared visual direction

Designers and developers each have a different picture of what the product should look like. Every session re-derives what's already been decided. Color choices, typography, animation level — all implicit.

**Solution:** `/design-grill` — a 12-question interview that extracts visual direction and writes `DESIGN-BRIEF.md`. Every other skill reads this file first.

---

### Problem 2: Color is decided by gut, not system

The brand color appears on 28% of the screen. Neutrals are pure gray with no hue whisper. Shadows are `rgba(0,0,0,0.1)`. Hover states look identical to their base. The UI feels flat or garish or lifeless — and no one knows why.

**Solution:** `/uicolor` — extracts the real rendered color palette with coverage percentages, diagnoses every imbalance using HSB theory, and corrects it systematically. Never adjusts hex values by guessing.

---

### Problem 3: Hardcoded values accumulate silently

A hex color appears in 43 places. Spacing values are duplicated across 200 files. Changing the primary color requires a grep-and-replace prayer. The design system exists in Figma but not in code.

**Solution:** `/tokens` — finds every hardcoded design value, proposes a three-layer token system (primitives → semantic → component), replaces them one migration at a time.

---

### Problem 4: Animations ship without intention

The UI has 8 different easing functions, 5 different durations, and 3 components that ignore `prefers-reduced-motion`. The landing page doesn't animate at all. The dashboard is so animated it feels frantic.

**Solution:** `/animate` — audits every transition and animation, applies consistent motion principles from a single design brief, and always adds `prefers-reduced-motion` support.

---

### Problem 5: Copy is treated as a second-class citizen

CTAs say "Submit". Error messages say "Something went wrong". Tooltips are absent. Marketing copy uses passive voice and buries the value proposition. No one reads it — and no one audits it.

**Solution:** `/copy` — rewrites every user-facing string. One category at a time. Active voice, specific value, accessible labels. Verifies visually on every screen.

---

### Problem 6: Accessibility is an afterthought

The tab order is wrong. Focus indicators are invisible. Screen readers encounter unlabeled icons, missing form labels, and dynamic updates that never announce. The contrast ratio is 3.8:1 — just under the line.

**Solution:** `/a11y` — runs axe-core programmatically, walks keyboard navigation manually, measures contrast ratios, and fixes violations in priority order (impact × user base).

---

### Problem 7: Landing pages are built, not designed for conversion

The hero talks about features instead of outcomes. The CTA is below the fold. There's no social proof in the top 25% of the page. The meta description is missing. The page converts at 1.2%.

**Solution:** `/landing` — audits conversion signals section by section, checks CTA placement at each scroll quartile, verifies OG tags, and rewrites copy using the section-order formula.

---

### Problem 8: UI changes ship without visual verification

"It looks fine on my machine." Components are changed without looking at them rendered. Mobile viewports are never checked. Color changes affect 40 places but only 3 are reviewed.

**Solution:** Every skill takes before/after screenshots at both desktop (1280px) and mobile (375px) viewports using Playwright. Nothing ships without a visual check.

---

## Skills

| Skill | What it does | When to use |
|-------|-------------|-------------|
| `/ui-init` | One-time setup: installs Playwright + axe-core, identifies token home, updates CLAUDE.md | Before using any other skill on a new project |
| `/design-grill` | 12-question visual direction interview → writes `DESIGN-BRIEF.md` | Before any UI work begins |
| `/uiux` | Redesigns any screen — pixel-perfect, recursive, verifies visually | When a screen needs a complete redesign |
| `/uicolor` | Color audit and correction using HSB theory and 60-30-10 | When colors feel off, flat, garish, or lifeless |
| `/animate` | Adds or fixes animations and micro-interactions | When adding motion or fixing inconsistent transitions |
| `/copy` | Audits and rewrites all user-facing strings | When CTAs are weak, errors are vague, or tooltips are missing |
| `/a11y` | Fixes WCAG 2.1 AA violations | When shipping an accessible product or fixing audit failures |
| `/tokens` | Finds hardcoded values and replaces with design tokens | When the design system lives in Figma but not in code |
| `/landing` | Optimises marketing/product landing pages for conversion | When conversion rate is low or the page doesn't tell a clear story |
| `/ui-design-principles` | Reference: design principles all skills follow | Background reading — not invoked directly |

---

## Quick start

```bash
# Install skills into ~/.claude/skills/
bash scripts/install.sh

# Then, in any project:
# 1. Set up the project for UI work
/ui-init

# 2. Establish visual direction
/design-grill

# 3. Redesign the defining screen
/uiux

# 4. Fix color balance
/uicolor

# 5. Add motion
/animate

# 6. Fix copy
/copy

# 7. Fix accessibility
/a11y

# 8. Build the token system
/tokens
```

---

## Recommended order

For a new project with no existing UI:
```
/design-grill → /uiux → /uicolor → /animate → /copy → /a11y → /tokens
```

For an existing product:
```
/design-grill → /tokens → /uicolor → /a11y → /copy → /animate
```

For a landing page specifically:
```
/design-grill → /landing → /uicolor → /copy → /a11y
```

---

## Prerequisites

- Claude Code
- Node.js 18+
- A project with a dev server (any framework)

The `/ui-init` skill handles installing Playwright and axe-core.

---

## Structure

```
skills/
├── ui-init/          SKILL.md
├── design-grill/     SKILL.md + QUESTIONS.md
├── uiux/             SKILL.md + PRINCIPLES.md
├── uicolor/          SKILL.md + COLOR-THEORY.md
├── animate/          SKILL.md + PATTERNS.md
├── copy/             SKILL.md + PRINCIPLES.md
├── a11y/             SKILL.md + WCAG.md
├── tokens/           SKILL.md + SYSTEMS.md
├── landing/          SKILL.md + CONVERSION.md
└── ui-design-principles/ SKILL.md
scripts/
└── install.sh
docs/
└── adr/
```

Each skill directory contains:
- `SKILL.md` — the full skill protocol (what Claude does when invoked)
- A companion reference file (color theory, WCAG rules, conversion principles, etc.)

---

## License

MIT
