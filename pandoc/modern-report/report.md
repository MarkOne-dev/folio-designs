---
title: Modern Report
subtitle: A restrained system for technical communication
author: Folio Design Team
date: 17 December 2026
---

# The case for designed documentation {.folio-section}

Documentation is not a container for information. It is the interface through which a team makes decisions, shares context, and preserves operational memory.

::: {.callout kind="success" title="Design principle"}
A document should make the next action obvious — whether that action is reading, deciding, implementing, or reviewing.
:::

## A visual contract

A good preset makes the right things easy to scan. It gives structure to long pages without competing with the content, and it uses emphasis only when emphasis carries meaning.

| Concern | Decision | Signal |
|:--|:--|:--|
| Hierarchy | Clear section rhythm | Scale and whitespace |
| Navigation | Stable page context | Header and footer |
| Emphasis | Semantic callouts | Color and weight |

# A system, not a skin {.folio-section}

The preset is built from a small vocabulary of components. Each component has a clear role, a controlled visual weight, and an implementation for every supported rendering engine.

## Component anatomy

::: {.callout kind="warning" title="Implementation note"}
Components should expose intent — `warning`, `success`, and `info` — rather than forcing authors to choose arbitrary colors.
:::

```{.code-block .javascript}
const message = callout({
  title: "A semantic message",
  kind: "info"
});
```

::: {.quote}
Consistency is not repetition. It is the quiet confidence that every part belongs to the same system.
:::

# Adoption checklist {.folio-section}

- Define the document intent before choosing a preset.
- Use one primary accent and reserve it for meaning.
- Keep examples short enough to scan and real enough to trust.
- Treat the footer, table of contents, and references as part of the design.

## References

1. Folio Design Principles. Internal working paper, 2026.
2. Documentation Systems for Product Teams. Folio Research, 2025.
3. Typesetting as an Information Architecture. Design Systems Review, 2024.
