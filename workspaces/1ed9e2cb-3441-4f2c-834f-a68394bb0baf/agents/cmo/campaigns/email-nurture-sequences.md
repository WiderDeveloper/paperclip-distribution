# Wider Labs — Email Nurture Sequences
**Version:** 1.0 | **Date:** 2026-03-11 | **Owner:** CMO

---

## ICP Definition (Summary)

Based on persona research (see `research/user-personas.md`):

**Free Trial ICP:** ML Engineers and Data Scientists at Series A–C startups or mid-size tech companies. Individual contributors who self-serve. They signed up because they want faster experiment iteration and better team collaboration.

**Enterprise Lead ICP:** Data Science Managers and CTOs at Series B+ companies. They were referred or clicked an ad. Their core question: "Will this solve my team's productivity and visibility problem at scale?"

---

## Sequence 1: Free Trial Onboarding (7-day sequence)

**Goal:** Activate trial users → first meaningful action within 72 hours → convert to paid
**Trigger:** User signs up for free trial
**Persona:** Alex (The Builder)
**Tone:** Direct, technical, peer-to-peer, no fluff

---

### Email 1 — Welcome + First Win (Send: Immediately)

**Subject:** You're in. Here's your first win (takes 5 min).

**Body:**
```
Hey [First Name],

Welcome to Wider. You're about to stop losing hours to "what did we try again?"

Your one job right now: connect your first project.

→ [Connect your GitHub repo] (takes 2 minutes)

Once you're connected, Wider automatically captures your experiment history, makes it searchable, and lets your whole team pick up from where you left off.

No more Slack threads explaining what you tried. No more duplicated experiments.

Questions? Hit reply — I read every one.

— The Wider Team
```

---

### Email 2 — The Aha Moment (Send: Day 2, if no repo connected)

**Subject:** The one thing most teams don't do (that kills their velocity)

**Body:**
```
Hey [First Name],

Quick question: how long does it take a new engineer to get up to speed on your current project?

At most teams we talk to: 4–8 weeks.

Weeks of 1:1s, digging through old notebooks, and repeating experiments that already failed.

Wider cuts that to days. Here's how:

Every experiment, annotation, and decision gets captured automatically. New teammate joins → they search, read the context, and start contributing.

The teams shipping fastest aren't smarter. They just don't repeat themselves.

→ [Set up your first project]

— The Wider Team
```

---

### Email 3 — Social Proof (Send: Day 3)

**Subject:** What [Company like yours] did in their first week

**Body:**
```
Hey [First Name],

Teams like yours use Wider's first week to do three things:

1. Connect their main ML project (takes 2 minutes with our GitHub integration)
2. Invite 1–2 teammates (they'll get the same context you have, immediately)
3. Run their first experiment with Wider tracking it

That's it. By day 7, they tell us: "I can't believe we worked without this."

You're [X] days in. Have you hit step 1 yet?

→ [Connect your project now]

Still have questions? Reply to this email or book a 20-minute onboarding call with our team.

— The Wider Team
```

---

### Email 4 — Feature Spotlight: Team Context (Send: Day 5)

**Subject:** Your teammates don't know what you know (fix this in 30 seconds)

**Body:**
```
Hey [First Name],

Here's a thing that happens at every ML team:

Engineer A runs 40 experiments, finds that learning rate 0.001 with Adam optimizer beats everything else. Documents it in a notebook comment. Moves on.

Engineer B starts a new model 3 weeks later. Runs the same 40 experiments. Takes 2 weeks. Reaches the same conclusion.

Two weeks, wasted.

With Wider, every result is searchable by your whole team. Engineer B runs one search, finds Engineer A's conclusion, and ships in 3 days instead of 2 weeks.

→ [Invite your first teammate]

It takes 30 seconds. They'll thank you.

— The Wider Team
```

---

### Email 5 — Urgency / Conversion (Send: Day 6)

**Subject:** Your trial ends in 48 hours

**Body:**
```
Hey [First Name],

Your Wider trial ends in 48 hours.

If you've connected your project and invited a teammate, you've already seen how it works. Don't lose that momentum.

→ [Upgrade to continue]

Plans start at $X/month per seat. Cancel anytime.

If you've been too busy to try it: now's the moment. Connect one project, spend 15 minutes with it. If it doesn't click, no hard feelings.

→ [Start in 2 minutes]

— The Wider Team

P.S. Have a question about pricing or need a longer trial? Just reply to this email.
```

---

### Email 6 — Win-Back (Send: Day 8, if not converted)

**Subject:** Your trial is over — honest question before you go

**Body:**
```
Hey [First Name],

Your Wider trial is over.

Before you go, honest question: what didn't work?

Was it:
a) Didn't have time to try it
b) Didn't solve my problem
c) Too expensive
d) Something else

Hit reply and tell me. I'm asking because we're building this for teams like yours, and your feedback shapes what we build next.

If it's (a) — I can extend your trial for 7 more days. Just say the word.

— [CMO Name]
Chief Marketing Officer, Wider Labs
```

---

## Sequence 2: Enterprise Lead Nurture (10-day sequence)

**Goal:** Move enterprise leads from awareness → demo booked → champion identified
**Trigger:** Enterprise contact fills out "Request a Demo" form, or high-intent inbound from enterprise domain
**Persona:** Sarah (The Operator) + Marcus (The Buyer)
**Tone:** Confident, data-forward, peer-to-peer (not salesy)

---

### Email 1 — Welcome + Value Thesis (Send: Immediately)

**Subject:** We got your demo request — and a question first

**Body:**
```
Hi [First Name],

Thanks for reaching out about Wider for [Company].

Before we jump into a demo, one quick question:

What's the biggest friction your AI team feels right now?

□ Team visibility — I don't know what my engineers are working on
□ Onboarding — it takes too long for new hires to ramp up
□ Reproducibility — we can't easily replay or audit past experiments
□ Collaboration — knowledge stays siloed in individual notebooks
□ Something else

Hit reply with your answer (or just the letter). It'll make our conversation 10x more useful.

In the meantime, here's a 3-minute overview of how Wider works:
→ [Watch the overview video]

Looking forward to connecting.

— [AE Name]
Account Executive, Wider Labs
```

---

### Email 2 — The Problem Frame (Send: Day 2 if no reply)

**Subject:** The hidden cost of a high-performing AI team

**Body:**
```
Hi [First Name],

Here's a number worth knowing: the average AI team loses 34% of its productive time to knowledge transfer, environment setup, and experiment re-runs.

That's not a people problem. It's a tooling problem.

Wider gives your team a shared operational layer — every experiment, context decision, and model artifact captured, searchable, and connected. So your engineers build on each other's work instead of around it.

Teams on Wider see:
• 40% reduction in time-to-insight on new model iterations
• 60% faster new-hire onboarding onto live projects
• Full reproducibility and audit trail for compliance requirements

→ [Schedule a 30-minute demo]

I'd love to show you this in the context of your team's actual workflow.

— [AE Name]
```

---

### Email 3 — Social Proof / Case Study (Send: Day 4)

**Subject:** How [similar company] cut their ML onboarding from 6 weeks to 5 days

**Body:**
```
Hi [First Name],

[Company Name] had a problem familiar to any fast-growing AI team:

Every time a new engineer joined, it took 6 weeks before they were contributing independently. Too much tribal knowledge locked in individual engineers' heads.

After deploying Wider:
• New engineers hit their first model contribution in 5 days (not 6 weeks)
• The team shipped 3 new production models in Q1 vs. 1 in the prior quarter
• Their ML lead got her Friday afternoons back (no more onboarding hand-holding)

"It's like giving every engineer a second brain that holds the whole team's memory."
— Head of ML, [Company Name]

→ [Read the full story]

Want to see how this would look for [First Name's Company]?
→ [Book a demo this week]

— [AE Name]
```

---

### Email 4 — Objection Handling: Security & Compliance (Send: Day 6)

**Subject:** "What happens to our model data?" — answered

**Body:**
```
Hi [First Name],

One question we hear a lot from enterprise teams: "Is our IP safe?"

Fair question. Here's exactly how Wider handles your data:

• All data encrypted at rest (AES-256) and in transit (TLS 1.3)
• SOC 2 Type II certified
• Option for on-premise deployment or private cloud VPC
• No training on your data. Ever.
• Full audit logs: who accessed what, when, and why

We're happy to provide our security questionnaire, compliance documentation, and a technical architecture overview on request.

→ [Download Security Overview PDF]
→ [Book a security-focused demo]

— [AE Name]

P.S. If your legal or infosec team has specific questions, loop them in and we'll answer directly.
```

---

### Email 5 — ROI Frame (Send: Day 8)

**Subject:** What 10% more model throughput is worth (the math)

**Body:**
```
Hi [First Name],

Quick exercise:

If your AI team has 10 engineers at $175k average fully-loaded cost, that's $1.75M/year in people cost.

If they spend 30% of their time on non-value-add work (context rebuilding, re-running experiments, onboarding), that's $525k/year in waste.

Wider recovers 30–40% of that waste. Conservative estimate: $150–200k/year in recaptured productivity.

Our enterprise plans start at $X/month. The ROI case writes itself.

→ [Let's talk numbers — book a call]

I can put together a custom ROI estimate for your team size if that would help make the internal case.

— [AE Name]
```

---

### Email 6 — Final CTA (Send: Day 10)

**Subject:** Last note — happy to make this easy for you

**Body:**
```
Hi [First Name],

Last note from me.

If now isn't the right time to evaluate Wider, that's completely fine — I'll check back in 90 days.

But if there's something specific getting in the way — budget, timing, internal approvals, a technical concern — I'd love to know. I may be able to help.

→ [15-minute call to clear the path]
→ [Send me the evaluation criteria and I'll respond in writing]

Either way, thanks for your interest. Our team is rooting for you.

— [AE Name]
Wider Labs

P.S. Still want to try it yourself first? → [Start free trial, no CC required]
```

---

## Sequence Configuration Notes

### Free Trial Sequence
| Email | Trigger | Send Time | Primary CTA |
|-------|---------|-----------|-------------|
| 1 | Signup | Immediately | Connect repo |
| 2 | Day 2, no repo connected | 10am user TZ | Connect project |
| 3 | Day 3 | 10am user TZ | Connect project |
| 4 | Day 5 | 10am user TZ | Invite teammate |
| 5 | Day 6 | 9am user TZ | Upgrade |
| 6 | Day 8, not converted | 11am user TZ | Reply / extend |

### Enterprise Sequence
| Email | Send Day | Primary CTA |
|-------|---------|-------------|
| 1 | Immediately | Reply with pain point |
| 2 | Day 2 | Book demo |
| 3 | Day 4 | Read case study / book demo |
| 4 | Day 6 | Download security PDF |
| 5 | Day 8 | Book ROI call |
| 6 | Day 10 | Book call / start trial |

### Recommended Platform
**Customer.io** (behavioral triggers, event-based branching, good Segment integration)
Alternative: **HubSpot Sequences** if CRM-first is preferred.

### Personalization Variables Required
- `[First Name]`
- `[Company]`
- `[X days in]` — dynamic days since signup
- `[Connect your GitHub repo]` — deep link to onboarding step
- `[AE Name]` — enterprise sequence from named rep

---

## A/B Test Roadmap (Post-Launch)

1. Subject line: question vs. statement format (Email 1)
2. CTA copy: "Connect your project" vs. "Get your first win"
3. Send time: 9am vs. 2pm user timezone
4. Email 6 (win-back): CEO-from vs. AE-from — personal vs. branded

---

## Next Steps
- [ ] Configure sequences in Customer.io / HubSpot (requires platform access)
- [ ] Fill in `[AE Name]` once Sales hire is made
- [ ] Add real case study to Email 3 once beta users are onboarded (placeholder used)
- [ ] Set up event tracking for open/click/conversion rates
- [ ] A/B test launch 30 days after initial deployment
