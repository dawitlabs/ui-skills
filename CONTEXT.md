# Context — UI Skills

Glossary for the UI skills system. These terms have precise meanings here — use them consistently.

---

## Skill

A `SKILL.md` file that defines a protocol Claude follows when invoked via a slash command. A skill has a name, a description, and a body of numbered phases with exact bash commands and checklists.

Not: a prompt, a template, an instruction set, a plugin.

---

## Companion file

A reference document paired with a skill that contains deep domain knowledge (color theory, WCAG rules, conversion principles). The skill's SKILL.md references it; Claude reads it during execution.

Examples: `COLOR-THEORY.md`, `WCAG.md`, `CONVERSION.md`, `QUESTIONS.md`

---

## Design brief

`DESIGN-BRIEF.md` — a file written by `/design-grill` to the project root that captures visual direction: brand personality, color system, typography, animation level, component style. All visual skills read it before starting.

Not: a spec, a PRD, a Figma file, a style guide.

---

## Token home

The file where design tokens (colors, spacing, typography) live in the target project. Usually `globals.css` (CSS custom properties), `tailwind.config.ts` (Tailwind theme), or `tokens.json` (Style Dictionary). `/tokens` reads and writes here. `/ui-init` identifies it.

---

## Visual verification

Taking before/after Playwright screenshots at desktop (1280×900) and mobile (375×812) viewports to confirm a change looks correct. Required by every skill that touches visual output.

---

## Coverage percentage

The fraction of page area occupied by a given color, as measured by `_uicolor_extract.mjs`. Used to enforce the 60-30-10 rule. "Primary color coverage" should be ≤10%.

---

## Three-layer token model

The canonical token architecture: **primitives** (raw values: `--color-blue-600: #2563eb`) → **semantic** (role-named: `--color-primary: var(--color-blue-600)`) → **component** (scoped: `--button-bg: var(--color-primary)`). `/tokens` enforces this hierarchy.

---

## Squint test

A visual review technique: look at a screenshot with eyes slightly blurred/unfocused. The first color that draws the eye should be the most important element on the screen. Used by `/uicolor` to verify color hierarchy.

---

## HSB

Hue-Saturation-Brightness — the color model all `/uicolor` adjustments use. Never adjust hex values by guessing. Convert to HSB, apply the rule (darker: S+10 B-15 hue toward primary; lighter: S-20 B+20 hue toward secondary), convert back.

---

## 60-30-10

The palette ratio: 60% dominant (neutral background), 30% secondary (structural elements), 10% accent (brand/primary). Measured via pixel coverage from `_uicolor_extract.mjs`.
