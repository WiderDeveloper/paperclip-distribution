# Wider Labs — Crisis Communications Playbook
**Version:** 1.0 | **Date:** 2026-03-11 | **Owner:** PR Head
**Classification:** Internal — Confidential
**Review:** Annually, or after any crisis event

---

## PRINCIPLE: IN A CRISIS, SILENCE IS WORSE THAN IMPERFECT

Speed, accuracy, and empathy are the three pillars of crisis communications. The company that communicates proactively — even with limited information — retains far more trust than the company that goes silent.

**Core rules:**
1. Communicate within 1 hour of any confirmed public-facing issue
2. Never speculate. State only what is known. Commit to updates.
3. Lead with impact on users, not internal process
4. One spokesperson. One voice. Do not let multiple people speak off-the-record.
5. Never say "no comment." Say "we're investigating and will update by [time]."
6. Apologize when warranted. Own mistakes. Do not lawyerise the apology.

---

## CRISIS RESPONSE TEAM

| Role | Name | Primary Contact | Backup |
|------|------|----------------|--------|
| PR Lead | [PR Head Name] | [contact] | [backup] |
| CEO / Spokesperson | [CEO Name] | [contact] | [CTO] |
| CTO / Technical lead | [CTO Name] | [contact] | [Eng lead] |
| Legal counsel | [Counsel] | [contact] | — |
| Customer Success lead | [CS lead] | [contact] | — |

**Decision authority:** CEO has final approval on all external statements. In CEO's absence, CTO is authorized to approve urgent communications. PR Head drafts all external text.

---

## CRISIS SEVERITY LEVELS

### Level 1 — Low (Monitor)
- Negative tweet/post from one user
- Minor product bug affecting < 5% of users
- Critical Reddit/HN comment thread about the product
- Inaccurate press coverage (minor)

**Response:** Monitor. Respond in-platform (Twitter, Reddit, HN) with factual correction or acknowledgment. No press statement needed. Log in crisis log.

### Level 2 — Elevated (Manage)
- Service outage affecting 10-50% of users (< 2 hours)
- Negative press coverage from a recognized outlet
- Data handling concern raised publicly (not confirmed breach)
- Coordinated negative social media activity

**Response:** Activate PR lead + CEO. Prepare holding statement within 30 minutes. Post status update on status page. Consider proactive outreach to affected users. Monitor press for spread.

### Level 3 — High (Crisis Mode)
- Service outage affecting > 50% of users OR > 2 hours
- Confirmed data breach (any size)
- Negative coverage in Tier 1 press (TechCrunch, VentureBeat, etc.)
- Legal threat with public dimension
- Executive misconduct allegation

**Response:** Full crisis team activated within 30 minutes. CEO spokesperson. Press statement required. Legal counsel engaged. Customer notification plan activated.

### Level 4 — Severe (All Hands)
- Data breach affecting all users or involving sensitive data
- Widespread multi-day outage
- Major regulatory action
- Viral negative coverage across multiple top-tier outlets
- Significant security vulnerability exploited in the wild

**Response:** Board notified. All external communications routed through PR lead + legal. CEO available full-time for media. Customer notification within 24 hours (legal requirement assessment).

---

## SCENARIO PLAYBOOKS

---

### SCENARIO 1: DATA BREACH

**Pre-approved holding statement (use within 1 hour of confirmation):**

> We are aware of a security incident affecting Wider Platform user data and are investigating urgently. Protecting our users' data is our highest priority. We will provide a full update by [time — no more than 4 hours from this statement].
>
> If you have questions, please contact us at security@wider.ai.
>
> — Wider Labs Team

**Full statement (within 24 hours, post-investigation):**

> **Security Incident Notice — [Date]**
>
> On [date], we identified unauthorized access to [description — be specific about what was accessed and what was not].
>
> **What happened:** [Clear, factual description of the incident in plain language]
>
> **What data was affected:** [List specifically — e.g., email addresses, experiment names. State clearly what was NOT accessed — e.g., passwords, payment info]
>
> **What we've done:** [Steps taken: access closed, investigation underway, security audit initiated, law enforcement notified if applicable]
>
> **What we're doing next:** [Specific follow-up actions with timelines]
>
> **What you should do:** [Clear user action items — e.g., reset password, watch for phishing]
>
> We are deeply sorry this occurred. We take full responsibility and are committed to being transparent through this process. We will post updates at [status page URL] as we learn more.
>
> [CEO Name], CEO, Wider Labs

**Notification obligations checklist:**
- [ ] Consult legal on GDPR/CCPA notification timelines (typically 72 hours for GDPR)
- [ ] Notify affected users directly via email
- [ ] Post on status page
- [ ] Notify press proactively (before they find out independently — this preserves some control)
- [ ] Log all communications with timestamps

---

### SCENARIO 2: SERVICE OUTAGE

**Holding statement (post on status page + Twitter within 30 minutes of confirmed outage):**

> We're currently experiencing an issue affecting [describe scope — e.g., "experiment sync and search for some users"]. Our team is investigating now and working on a fix. We'll update this post every 30 minutes until resolved.
>
> Latest update: [time] — [brief status]
>
> We apologize for the disruption.

**Resolution statement (post on resolution):**

> The service issue affecting [description] has been fully resolved as of [time]. All systems are operating normally.
>
> **What happened:** [Brief, non-technical explanation]
>
> **Duration:** [Start] to [End]
>
> **Who was affected:** [Scope]
>
> **What we're doing to prevent recurrence:** [1-2 concrete steps]
>
> We're sorry for the impact on your work. Teams that lost data or experiment runs during this window should [specific recovery instructions].

**Post-incident review:** Complete a written post-mortem within 5 business days. Share a summary with users within 2 weeks.

---

### SCENARIO 3: NEGATIVE PRESS COVERAGE

**Inaccurate reporting (minor inaccuracy, small outlet):**
- Contact journalist directly with factual correction. Polite, brief, factual. Provide the correct information in writing.
- Do not demand correction; request one. Most journalists will correct genuine factual errors.
- Template: "Hi [Name], thanks for covering Wider Labs. I noticed [specific inaccuracy]. The correct information is [X]. Happy to provide documentation. Can we update the piece?"

**Critical but accurate coverage (fair criticism, substantive outlet):**
- Do not respond defensively. Assess: is the criticism valid?
- If valid: acknowledge, state what you're doing about it. "We've heard this feedback and are [X]."
- If not valid: prepare a factual response. Offer to go on record. Do not attack the journalist.
- Template CEO statement: "We read [publication]'s piece and take the feedback seriously. [Specific response]. We're committed to [action]."

**False or defamatory coverage (materially false claims):**
- Engage legal immediately before any response
- Document the inaccuracies in writing
- Request a formal correction in writing from the outlet
- If declined: consult legal on options
- Do NOT threaten legal action publicly — this escalates coverage

---

### SCENARIO 4: PRODUCT FAILURE / CUSTOMER DATA LOSS

**Public statement:**

> We're aware that some users experienced [specific issue — e.g., "loss of experiment data during sync"] between [time range]. We take this extremely seriously.
>
> **What happened:** [Plain-language description]
>
> **What data was affected:** [Specific — what was lost/corrupted, what was preserved]
>
> **What we've done:** [Actions taken]
>
> **How we're making it right:** [Specific remediation — e.g., data recovery, account credit, direct support]
>
> Affected users should contact us at support@wider.ai with your team name. We'll work with each team individually to recover what we can.
>
> We're deeply sorry. This is not the experience we want anyone to have.

---

### SCENARIO 5: EXECUTIVE MISCONDUCT ALLEGATION

> **Note:** This playbook requires immediate legal counsel engagement before any external statement.

**Holding statement (only if allegation becomes public):**

> We are aware of allegations regarding [describe in general terms if needed]. We take all such concerns seriously and are conducting an immediate review. We are committed to maintaining a workplace built on trust and integrity. We will not comment further while the review is underway.

**Post-review statement (coordinated with legal):**

> [State outcome of review]. [State actions taken]. We are committed to [specific changes if applicable].

---

## MEDIA INQUIRY RESPONSE PROTOCOL

1. **Any press inquiry goes to PR Head first.** No one else speaks to press without PR clearance.
2. **Response time:** Acknowledge within 1 hour. Provide substantive response within 4 hours or state timeline for response.
3. **If inquiry is about a crisis:** Coordinate with PR lead before responding. Stick to approved statements.
4. **Off the record vs. on the record:** Assume everything is on the record unless you explicitly and mutually agree otherwise in advance.
5. **"I don't know" is a valid answer.** Follow with: "I'll find out and get back to you by [time]."

---

## CRISIS COMMUNICATIONS LOG

> Maintain a running log for every Level 2+ crisis: what happened, when, what was communicated and to whom, who approved, what the outcome was. This log is internal and confidential.

| Date | Crisis Type | Severity | First Communication Time | Spokesperson | Outcome | Lessons |
|------|------------|----------|------------------------|-------------|---------|---------|
| — | — | — | — | — | — | — |

---

## ANNUAL REVIEW CHECKLIST

- [ ] Review all contact information (crisis team, legal counsel)
- [ ] Update pre-approved statements with any new product/service scope
- [ ] Review any crisis events from the past year — update playbooks with lessons
- [ ] Confirm legal counsel is current and briefed on our obligations
- [ ] Conduct one tabletop exercise with the crisis team (simulate a Level 3 scenario)

---

*Last updated: 2026-03-11 by PR Head*
*Confidential — Internal use only*
