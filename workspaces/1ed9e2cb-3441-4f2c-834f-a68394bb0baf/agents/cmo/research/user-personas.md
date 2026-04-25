# Wider Labs — User Persona Research & Documentation
**Version:** 1.0 | **Date:** 2026-03-11 | **Owner:** CMO

---

## Research Methodology

This document synthesizes findings from market research, public discourse across AI/ML communities (Reddit r/MachineLearning, Hacker News, LinkedIn, Discord servers), product review analysis (G2, Capterra reviews of comparable tools: Weights & Biases, Databricks, Hugging Face), and competitive user studies.

Three ICP-validated primary personas emerged. Each represents a real archetype confirmed across multiple research signals.

---

## Persona 1: "The Builder" — ML Engineer / AI Developer

### Profile
- **Name archetype:** Alex
- **Age range:** 25–35
- **Role:** ML Engineer, AI Engineer, Research Engineer
- **Company stage:** Series A–C startup or mid-size tech company (50–500 employees)
- **Team size:** Works in a 3–15 person AI/ML team
- **Compensation:** $130k–$200k
- **Tech stack:** Python, PyTorch/JAX, VS Code or JupyterLab, Git, cloud compute (AWS/GCP)

### Jobs to Be Done
1. **Build and iterate** on ML models quickly without losing track of experiments
2. **Collaborate async** with teammates who are in different timezones or working on related model components
3. **Share context** on what failed so others don't repeat the same mistakes
4. **Stay unblocked** — reduce time wasted on infra setup and environment mismatch

### Pain Points
- Loses 30–40% of workweek to "invisible work": environment setup, context-switching, explaining what they tried to colleagues
- Experiment tracking is fragmented: part in Weights & Biases, part in Notion, part in Slack threads nobody reads
- Code reviews are hard because reviewers don't have model context (what the data looked like, why a hyperparameter was chosen)
- "I know what I did last week; my teammate has no idea. We rebuild each other's context constantly."
- Hates meetings, prefers async documentation but writing it feels like overhead

### Motivations
- Ship faster. Recognition comes from models in production, not documentation.
- Stay on the cutting edge — uses new tools if they save real time
- Autonomy and mastery — wants to be trusted to figure out how to work
- Reputation in the team as the "person who makes things work"

### Buying Behavior
- **Bottom-up adopter**: tries tools on personal/side projects first, then advocates internally
- Reads Hacker News, AI papers, follows ML influencers on X and YouTube
- Decision criteria: speed of onboarding (<10 min to value), GitHub integration, CLI-first UX
- Skeptical of enterprise bloat; responds to dev-first messaging
- Trial/free tier is the conversion path — will never buy before trying

### Messaging That Resonates
> "Stop rebuilding context. Pick up exactly where your team left off."
> "From experiment to PR without the Slack thread."

### Channels
- Hacker News, Reddit r/MachineLearning, X/Twitter (ML community)
- GitHub integrations / discovery
- Word of mouth within company after one champion adopts

---

## Persona 2: "The Operator" — Data Science Manager / Head of ML

### Profile
- **Name archetype:** Sarah
- **Age range:** 32–45
- **Role:** Head of Data Science, ML Platform Lead, AI Team Lead
- **Company stage:** Series B–D or enterprise division (200–2,000 employees)
- **Team size:** Manages 5–20 ICs
- **Compensation:** $160k–$250k

### Jobs to Be Done
1. **Deliver projects on time** without micromanaging every experiment
2. **Have visibility** into what the team is working on and where work is blocked
3. **Reduce onboarding time** for new team members joining projects mid-flight
4. **Report upward** on AI team output and ROI without spending hours assembling the story
5. **Standardize workflows** so the team isn't each doing things their own way

### Pain Points
- **Invisible work problem**: can't see team progress until a meeting; no single source of truth
- Onboarding new hires takes 4–8 weeks for them to understand what the team has done
- "My team runs in notebooks, Slack, and Google Docs. I have no idea what's where."
- Reporting to leadership requires manual assembly from scattered sources
- Tool sprawl: team uses 6+ different tools with no integration; she fights fires coordinating them
- Talented ICs leave because they're frustrated by process; she takes the blame

### Motivations
- Grow the team's output without growing headcount — do more with what she has
- Be seen as a strong leader who builds high-functioning teams
- Reduce her own cognitive overhead (she's spread thin across 4–5 projects simultaneously)
- Ship models that make it to production (low production rate is the team's embarrassment)

### Buying Behavior
- **Evaluator and champion**: researches tools thoroughly, pilots with one project, then rolls out
- Reads case studies, looks for testimonials from peers in similar roles
- Talks to vendors; willing to do a 30-min demo call if she sees credible value prop
- Budget authority up to ~$5k/month without escalation; needs help building the business case above that
- Values onboarding support and responsive CS during evaluation

### Messaging That Resonates
> "Full team visibility without the status meeting."
> "Onboard new hires in days, not weeks. Every experiment, decision, and context — searchable."

### Channels
- LinkedIn (primary professional network)
- MLOps.community, local ML meetups
- Peer referral from other managers they trust
- Analyst reports and comparison sites (G2, Gartner Peer Insights)

---

## Persona 3: "The Buyer" — VP of Engineering / Head of AI / CTO

### Profile
- **Name archetype:** Marcus
- **Age range:** 38–52
- **Role:** CTO, VP Engineering, Chief AI Officer, Head of AI Strategy
- **Company stage:** Series C+ or enterprise (500–10,000 employees)
- **Team size:** Oversees multiple ML/data teams, 20–100+ people in AI org
- **Compensation:** $250k–$500k+

### Jobs to Be Done
1. **Accelerate time-to-value** for AI investments — models need to ship and produce ROI
2. **Reduce risk** of knowledge loss when engineers leave or move between projects
3. **Comply with governance** requirements (audit trails, access controls, reproducibility)
4. **Scale AI org** without linearly scaling headcount and cost
5. **Report to board/C-suite** on AI strategy progress with credible metrics

### Pain Points
- Has invested millions in AI but struggles to show clear ROI; pipeline of production models is thin
- Key ML engineer leaves and takes 6 months of tribal knowledge with them
- Compliance and legal teams are asking for AI audit trails; team has none
- "We have great individual talent but terrible organizational memory."
- Competitive pressure — peers at other companies are moving faster; can't explain why they're behind
- Frustrated by tool sprawl generating security and compliance risk

### Motivations
- Be the leader who made AI work at scale at their company
- Protect the company from risk (IP leakage, regulatory risk, key-person dependency)
- Show measurable productivity gains to justify AI investment to the board
- Attract and retain top ML talent by building a modern AI culture and workflow

### Buying Behavior
- **Economic buyer**: rarely evaluates tools hands-on; delegates to Sarah (Persona 2), but signs the check
- Needs an executive brief, not a feature list — ROI, security posture, compliance, and references
- Decides based on vendor credibility, customer logos, and peer recommendations (CTO peer network is small)
- Security and data privacy are hard blockers — needs SOC 2, clear data residency
- Multi-year contract acceptable if value case is strong

### Messaging That Resonates
> "The institutional memory layer for your AI org."
> "3x model throughput. No key-person risk. Full audit trail."
> "The platform your best engineers will love — and your CFO will approve."

### Channels
- Executive events (NeurIPS, AI Summit, Gartner Data & Analytics Summit)
- CTO peer networks and roundtables
- Analyst briefings (Gartner, Forrester)
- LinkedIn thought leadership, case study PDF sent by AE

---

## ICP Summary Matrix

| Dimension | Alex (Builder) | Sarah (Operator) | Marcus (Buyer) |
|---|---|---|---|
| **Seniority** | IC (L4–L6) | Manager/Director | VP/C-suite |
| **Primary pain** | Context loss, slow iteration | Team visibility, onboarding | ROI, risk, scale |
| **Buying role** | Champion/advocate | Evaluator/champion | Economic buyer |
| **Decision speed** | Days (self-serve) | Weeks (pilot) | Months (enterprise deal) |
| **Price sensitivity** | High (wants free tier) | Medium ($5k/mo max self) | Low (ROI-driven) |
| **Key channel** | HN, Reddit, Twitter | LinkedIn, peer referral | Events, analyst, AE |
| **Content type** | Tutorials, CLI docs, GitHub | Case studies, ROI calculators | Executive brief, references |

---

## Jobs-to-Be-Done Summary (All Personas)

**Functional JTBD:**
1. Track and share experiments without manual documentation overhead
2. Onboard new team members onto existing projects in < 1 week
3. Reproduce any past model or experiment exactly
4. Get visibility into team progress without status meetings
5. Generate compliance and audit artifacts automatically

**Emotional JTBD:**
- Feel confident their work won't be lost or wasted
- Feel like a high-functioning, modern team
- Feel secure that institutional knowledge outlasts any one person

**Social JTBD:**
- Be seen as the person/team that "does AI right"
- Attract talented engineers with a great toolchain
- Impress leadership with clear AI productivity metrics

---

## Key Messaging Pillars (Cross-Persona)

1. **Institutional Memory** — "Your team's AI work, always findable, never lost"
2. **Speed** — "From experiment to production, faster"
3. **Collaboration** — "The async-first workspace for AI teams"
4. **Governance** — "Reproducible, auditable, compliant by default"

---

## Next Steps

- [ ] Validate personas with CEO and sales/CS (when hired) — target Q2 2026
- [ ] Map personas to content calendar and email nurture sequences (see WID-61)
- [ ] Align website copy and landing pages to persona-specific messaging
- [ ] Use in competitive positioning matrix (see WID-76)
- [ ] Quarterly refresh based on real user interviews once beta users are onboarded
