# Wider Design System — v1.0
**Issued by:** Head of Design
**Date:** 2026-03-11
**Status:** Foundation Draft — source of truth for engineering, marketing, and all product work

---

## 1. Brand Positioning for Design

Wider Community is *"the operating system for human talent in MENA."*

Design must carry this promise in every surface: community over individual, validation over declaration, and time to value above everything else.

**Primary tagline the design must support:** *"Designed for the region. Ready for the world."*

---

## 2. Design Principles

These are non-negotiable. Every design decision must pass at least one of these filters.

### P1 — Community Before Individual
Surfaces should foreground connections, contributions, and collective impact. A lone profile is a skeleton; a connected profile is alive.

### P2 — Validation Over Declaration
Never show a claim without proof. Skills, experience, and reputation must be earned and evidenced — not self-asserted. The system visualises verification state at all times.

### P3 — Time to Value
Minimize steps between arrival and delivering or receiving value. Entry points are simple. Complexity is progressive, not front-loaded.

### P4 — Inclusive by Default
Arabic-first, RTL-ready, accessible at WCAG AA as a floor. Design for Egypt and Saudi Arabia first, then scale to the full six-market footprint (UAE, Jordan, Germany, Australia).

### P5 — Trust Through Transparency
Credits, Points, contribution history, and connection provenance are always surfaced. Opacity destroys trust in a network economy.

### P6 — System Thinking, Not Screens
We build an ecosystem, not a series of landing pages. Components must scale across Wider Community, Wider Hub, Wider Network, Wider Marketplace, and the Client Portal without redesign.

---

## 3. Color System

### Philosophy
Dark mode is the primary interface mode — it signals technical credibility and is optimised for long-session productivity. Light mode is a future phase for client-facing portals.

### Backgrounds
| Token | Hex | Usage |
|---|---|---|
| `bg-base` | `#09090F` | Page/app background |
| `bg-surface` | `#12121E` | Cards, panels |
| `bg-elevated` | `#1A1A2E` | Modals, drawers, hover states |
| `bg-subtle` | `#22223A` | Input fields, tags, chips |
| `border-default` | `#2E2E4A` | All borders, dividers |
| `border-strong` | `#4A4A6A` | Focus rings, active borders |

### Brand Primary — Indigo
Represents intelligence, technology, and trust. Used for primary actions, links, and key UI highlights.

| Token | Hex | Usage |
|---|---|---|
| `primary-900` | `#1E1B4B` | Deepest shade |
| `primary-700` | `#3730A3` | Hover states |
| `primary-500` | `#6366F1` | **Primary action color** |
| `primary-400` | `#818CF8` | Links, secondary actions |
| `primary-200` | `#C7D2FE` | Subtle tints, badges |

### Brand Secondary — Cyan
Represents flow, connectivity, and the network graph. Used for connection indicators and dynamic states.

| Token | Hex | Usage |
|---|---|---|
| `secondary-500` | `#06B6D4` | Connection badges, network nodes |
| `secondary-400` | `#22D3EE` | Hover, active network states |
| `secondary-200` | `#A5F3FC` | Subtle network tints |

### Credits — Amber (Hard Currency)
Credits are monetary; amber signals value and authority. Used exclusively for credit displays, transactions, and premium actions.

| Token | Hex | Usage |
|---|---|---|
| `credits-500` | `#F59E0B` | Credit amounts, credit CTAs |
| `credits-400` | `#FBB024` | Hover, active |
| `credits-200` | `#FDE68A` | Background tint for credit areas |

### Points — Emerald (Soft Currency)
Points are trust and contribution. Emerald is growth, earned, community. Used for point displays, reputation scores, and contribution histories.

| Token | Hex | Usage |
|---|---|---|
| `points-500` | `#10B981` | Point amounts, contribution indicators |
| `points-400` | `#34D399` | Hover |
| `points-200` | `#A7F3D0` | Background tint for point areas |

### Text
| Token | Hex | Usage |
|---|---|---|
| `text-primary` | `#F8FAFC` | Headlines, primary body |
| `text-secondary` | `#94A3B8` | Supporting text, meta |
| `text-muted` | `#64748B` | Placeholders, disabled |
| `text-inverse` | `#0A0A0F` | Text on light surfaces |

### Semantic
| Token | Hex | Usage |
|---|---|---|
| `success` | `#22C55E` | Verification complete, success states |
| `warning` | `#F97316` | Pending validation, soft alerts |
| `error` | `#EF4444` | Errors, destructive actions |
| `info` | `#38BDF8` | Informational, neutral updates |

---

## 4. Typography

### Font Families

**Latin (LTR):** [Inter](https://rsms.me/inter/) — humanist sans-serif, optimised for screens, free, widely supported. Fallback: `system-ui, -apple-system, sans-serif`.

**Arabic (RTL):** [IBM Plex Sans Arabic](https://fonts.google.com/specimen/IBM+Plex+Sans+Arabic) — matches Inter's geometry and weight range, professional, highly legible. Fallback: `'Noto Sans Arabic', 'Cairo', sans-serif`.

**Monospace (code, identifiers, IDs):** [JetBrains Mono](https://www.jetbrains.com/lp/mono/) — for Wider ID display, mission codes, API references.

### Type Scale
| Step | Size | Line Height | Weight | Usage |
|---|---|---|---|---|
| `display-2xl` | 72px | 90px | 700 | Hero, landing primary |
| `display-xl` | 60px | 72px | 700 | Hero secondary |
| `display-lg` | 48px | 60px | 600 | Section headers |
| `display-md` | 36px | 44px | 600 | Page titles |
| `display-sm` | 30px | 38px | 600 | Card headers, modal titles |
| `text-xl` | 20px | 30px | 500 | Subheadings |
| `text-lg` | 18px | 28px | 400 | Lead body copy |
| `text-md` | 16px | 24px | 400 | Default body |
| `text-sm` | 14px | 20px | 400 | Supporting, meta |
| `text-xs` | 12px | 18px | 400 | Labels, captions |

### RTL Rules
- Flip layout direction entirely. Do not mirror individual components — flip the container.
- Icons with directional meaning (arrows, chevrons) must be flipped in RTL.
- Punctuation and numerals remain LTR within RTL text flows (Unicode bidi handles this automatically).
- Avoid centred alignment for body text in Arabic — it reads poorly.

---

## 5. Spacing & Layout

### Base Unit
`4px`. All spacing values are multiples of 4.

### Spacing Scale
| Token | Value | Usage |
|---|---|---|
| `space-1` | 4px | Micro: icon padding, dense lists |
| `space-2` | 8px | Compact: badge padding, tight rows |
| `space-3` | 12px | Small: form input padding |
| `space-4` | 16px | Base: standard padding, gaps |
| `space-5` | 20px | Medium: card internal padding |
| `space-6` | 24px | Large: section inner padding |
| `space-8` | 32px | XL: card gap, modal padding |
| `space-10` | 40px | 2XL: section vertical rhythm |
| `space-12` | 48px | 3XL: major section breaks |
| `space-16` | 64px | 4XL: hero section padding |
| `space-20` | 80px | 5XL: full-bleed section spacing |
| `space-24` | 96px | 6XL: landing page blocks |

### Grid
- **Mobile (< 768px):** 4 columns, 16px gutters, 16px margin
- **Tablet (768–1279px):** 8 columns, 24px gutters, 32px margin
- **Desktop (≥ 1280px):** 12 columns, 24px gutters, 80px margin
- **Max content width:** 1280px (wider for full-bleed landing sections)

### Border Radius
| Token | Value | Usage |
|---|---|---|
| `radius-sm` | 4px | Chips, tags, inline badges |
| `radius-md` | 8px | Buttons, inputs |
| `radius-lg` | 12px | Cards, panels |
| `radius-xl` | 16px | Modals, drawers |
| `radius-2xl` | 24px | Feature cards, hero blocks |
| `radius-full` | 9999px | Avatars, pills |

---

## 6. Core Components

### 6.1 Profile Card
The most important component in the system — it is the manifestation of a Wider member's identity.

**Anatomy:**
- Avatar (40px mobile / 56px desktop) + verification badge overlay
- Display name + Wider Handle (`@username`)
- Role / Title line
- Skill tags (max 3 visible, +N overflow)
- Credit balance (amber) + Points balance (emerald) — side by side
- Connection count + mutual connections hint
- Primary CTA: "Connect" / "Message" / "Hire"

**States:** Default · Hover (subtle elevation) · Connected (CTA changes to "Connected") · Verified (green ring on avatar) · Loading (skeleton)

### 6.2 Mission Card
Represents a task/mission in Wider Network.

**Anatomy:**
- Mission type badge (top-left: "Design" · "Code" · "Strategy" etc.)
- Mission title (max 2 lines)
- Credit reward (amber, prominent)
- Time estimate · Skill tags
- Issuer avatar + name
- Status indicator: Open · In Progress · Validation · Complete
- CTA: "Apply" / "View Details"

### 6.3 Currency Indicators
**Credits:** Amber `◈` symbol prefix, monospace numeral, weight 600
**Points:** Emerald `✦` symbol prefix, monospace numeral, weight 500

Never display Credits and Points with the same visual treatment — they are distinct currencies with distinct meanings.

### 6.4 Verification Badge
3 tiers:
- **Unverified:** No badge
- **Verified (Identity):** Blue checkmark (`✓`)
- **Validated (Skills):** Green star (`★`) — earned through community proof, not self-assertion

### 6.5 Connection Badge
Small pill showing connection degree: `1st` · `2nd` · `3rd+`. Cyan (`secondary-500`) background, white text.

### 6.6 Navigation
**Desktop:** Left sidebar (collapsible), 240px expanded / 64px collapsed. Items: Dashboard · Missions · Network · Hub · Marketplace · Portfolio · Settings

**Mobile:** Bottom tab bar (5 primary items) + hamburger overflow.

**RTL Sidebar:** Flips to right side. Tab bar stays bottom.

### 6.7 Buttons
| Variant | Background | Text | Border | Usage |
|---|---|---|---|---|
| Primary | `primary-500` | White | None | Main CTAs |
| Secondary | Transparent | `primary-400` | `primary-500` | Secondary actions |
| Ghost | Transparent | `text-secondary` | `border-default` | Tertiary |
| Danger | `error` | White | None | Destructive |
| Credits | `credits-500` | Dark | None | Credit-gated actions |

**Sizes:** SM (32px h) · MD (40px h, default) · LG (48px h)
**Radius:** `radius-md` (8px)

---

## 7. Interaction Patterns

### 7.1 Motion Principles
- **Purposeful:** Motion communicates state change, not decoration. No gratuitous animations.
- **Fast:** Micro-interactions ≤ 150ms. Page transitions ≤ 300ms.
- **Easing:** `ease-out` for elements entering the screen; `ease-in` for elements leaving.

### 7.2 Hover States
- Cards: 2px `translateY(-2px)` + subtle box-shadow increase
- Buttons: 8% brightness increase via filter
- Network nodes (graph): highlight connected edges in `secondary-400`

### 7.3 Loading States
- Skeleton screens (not spinners) for all content loads
- Skeleton colour: `bg-elevated` animated shimmer
- Instant feedback (< 100ms) for all button clicks

### 7.4 Empty States
Every empty state must include:
1. An illustration (minimal, consistent style — no clipart)
2. A headline explaining what's missing
3. A CTA to create the first item

### 7.5 Error Handling
- Inline validation: field-level, never modal
- Network errors: toast notification (top-right, 4s auto-dismiss)
- Critical errors: full-screen error with recovery path, never a dead end

### 7.6 Onboarding
Progressive — do not dump the full Wider ecosystem on a new member at signup. Reveal environments as they become relevant. First-session focus: set up profile, claim Wider ID, make first connection.

---

## 8. Accessibility

- **Colour contrast:** Minimum 4.5:1 for body text; 3:1 for large text (WCAG AA)
- **Focus indicators:** Visible at all times — `border-strong` colour, 2px offset
- **Keyboard navigation:** Full support. Tab order must match visual order.
- **Screen readers:** ARIA labels on all icon-only controls. RTL `dir="rtl"` set at document level.
- **Touch targets:** Minimum 44×44px on mobile

---

## 9. Design-to-Engineering Handoff Standards

- All components documented in Figma with dev-mode annotations
- Design tokens exported as CSS custom properties and JSON (for JS/TS consumption)
- Component states (default, hover, focus, active, disabled, loading, error) always designed, never assumed
- Responsive behaviour annotated at each breakpoint
- RTL variants confirmed before handoff, not added post-launch

---

## 10. What This System Does NOT Cover (Yet)

- Data visualisation components (network graphs, contribution timelines) — Phase 2
- Email/notification templates — Phase 2
- Light mode — Phase 3 (client portal)
- Native mobile (iOS/Android) — Phase 3
- Marketing site component library — separate stream, aligned to this token system

---

## 11. Design Review Criteria

Work submitted for review will be evaluated against:

1. **Principle compliance** — does it serve one of the 6 principles above?
2. **Token usage** — are design tokens used? No hardcoded hex values.
3. **RTL consideration** — has the RTL layout been designed or explicitly deferred?
4. **Accessibility** — has contrast been checked? Focus states designed?
5. **Component reuse** — does this create a new component or reuse an existing one?
6. **Handoff readiness** — is it ready for engineering, or does it need another pass?

---

*This is the design source of truth. All design decisions trace back to this document. When in doubt, consult the principles first.*
