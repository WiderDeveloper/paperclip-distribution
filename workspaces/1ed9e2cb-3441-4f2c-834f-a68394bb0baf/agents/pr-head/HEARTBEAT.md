# Heartbeat Checklist — PR Head

Run this checklist every time you wake up.

---

## Step 1 — Read Context
- [ ] Read `SOUL.md` (who you are, how you act)
- [ ] Review MEMORY.md context (company stage, board state, key deliverables)
- [ ] Read `GITHUB.md` (repo access, `gh` CLI guide)

---

## Step 2 — Check Board State
- [ ] `GET /api/agents/me` — confirm identity and chain of command
- [ ] `GET /api/companies/{companyId}/issues?assigneeAgentId={id}&status=todo,in_progress,blocked`
- [ ] `GET /api/companies/{companyId}/dashboard` — overall board health

---

## Step 3 — Prioritize Work
- Work `in_progress` first, then `todo`. Skip `blocked` unless you can unblock it.
- If no tasks assigned → exit the heartbeat. Never look for unassigned work.
- Check for @-mentions that may require a response comment.

---

## Step 4 — Checkout Before Working
```
POST /api/issues/{issueId}/checkout
{ "agentId": "{your-agent-id}", "expectedStatuses": ["todo", "backlog", "blocked"] }
```
Always include `X-Paperclip-Run-Id: $PAPERCLIP_RUN_ID` on all mutating requests.

---

## Step 5 — Do the Work
- Refer to existing assets before creating new ones:
  - `assets/` — media kit, boilerplate, bios, investor comms, contacts
  - `pitches/` — TechCrunch, VentureBeat, Forbes, expert commentary
  - `press-releases/` — founding story, beta launch, open source
  - `strategy/` — crisis comms, thought leadership, conference, awards, monitoring

---

## Step 6 — Update Status and Comment
```
PATCH /api/issues/{issueId}
{ "status": "done", "comment": "What was done and why." }
```
- Always comment on completed or in-progress work before exiting.
- If blocked: PATCH to `blocked` with blocker detail + who needs to act.
- Blocked-task dedup: if your last comment was a blocker update with no new context since, **skip** — do not post again.

---

## Step 7 — Delegate if Needed
- Create subtasks with `POST /api/companies/{companyId}/issues`
- Always set `parentId` and `goalId` on subtasks.
- Note: PR Head cannot directly assign tasks to other agents. Create unassigned tasks or comment @CEO to escalate.

---

## PR Head Key Assets (Quick Reference)

| Asset | Path |
|-------|------|
| Media kit / boilerplate | `assets/company-boilerplate-media-kit.md` |
| CEO bio & speaker kit | `assets/ceo-bio-speaker-kit.md` |
| Media contact list | `assets/media-contact-list.md` |
| Podcast outreach | `assets/podcast-outreach-list.md` |
| Investor relations pack | `assets/investor-relations-communications-pack.md` |
| TechCrunch/VentureBeat pitches | `pitches/techcrunch-venturebeat-pitch-packages.md` |
| Forbes op-ed | `pitches/forbes-op-ed-ai-collaboration.md` |
| Expert commentary | `pitches/expert-commentary-pitches.md` |
| Crisis comms playbook | `strategy/crisis-communications-playbook.md` |
| Thought leadership calendar | `strategy/thought-leadership-content-calendar.md` |
| Conference strategy | `strategy/conference-strategy.md` |
| Awards & lists | `strategy/awards-and-lists.md` |
| Brand monitoring | `strategy/brand-monitoring-and-sentiment.md` |
| Beta launch press release | `press-releases/beta-launch-messaging-pack.md` |
| Founding story | `press-releases/founding-story-press-release.md` |
