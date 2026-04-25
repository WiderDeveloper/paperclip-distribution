# Wider Community — Technical Overview

**Author:** Founding Engineer
**Date:** 2026-03-11
**Scope:** Full tech stack audit across the Wider Community / ProductMasterz ecosystem

---

## 1. Ecosystem Map

Two GitHub organisations house all projects:

| Org | Focus |
|-----|-------|
| **ProductMasterz** | Core platform (Mujarrad) — backend, frontend, agents, docs |
| **Wider-Community** | Community products — website, QUD, AQWUM, machines, agents |

---

## 2. Tech Stack by Project

### Mujarrad Platform (core product)

#### Backend — `Mujarrad-Backend`
| Layer | Technology | Notes |
|-------|-----------|-------|
| Language | Java 21 | LTS, modern records/patterns |
| Framework | Spring Boot 3.4 | Web, Data JPA, Security, OAuth2 |
| Build | Gradle 8 | Shadow JAR for fat-JAR deployment |
| Database | PostgreSQL 15+ | Primary store; Flyway migrations |
| Graph DB | Neo4j | Relationship/knowledge graph |
| Cache | Redis | Session + hot data |
| Events | Apache Kafka | Event streaming |
| Auth | JWT (jjwt 0.12) + Google OAuth2 | Bearer tokens; client-side Google flow |
| ORM | Hibernate + Hypersistence Utils | JSONB support |
| Mapping | MapStruct | DTO ↔ entity mapping |
| Email | Resend (Java SDK) | Transactional emails |
| Status | **MVP 100% complete** (verified Oct 2025); pending production deploy |

#### Frontend — `Mujarrad-Frontend`
| Layer | Technology | Notes |
|-------|-----------|-------|
| Framework | Next.js 14 | App Router |
| Language | TypeScript | Strict mode |
| UI | React 18, Radix UI, shadcn/ui, Lucide | Accessible primitives |
| Styling | Tailwind CSS 3, tailwind-merge | |
| State | Zustand | Global state |
| Data fetching | TanStack Query (React Query) | Server state + caching |
| Forms | React Hook Form + Zod | Type-safe validation |
| Rich content | react-markdown, @uiw/react-md-editor, KaTeX, Mermaid | |
| Canvas | Excalidraw | Whiteboard/drawing feature |
| Drag & Drop | @dnd-kit | |
| Flow/Graph | ReactFlow | Visual graph editing |
| Auth | @react-oauth/google | |
| Testing | Jest, React Testing Library, Playwright, MSW | Unit + E2E |

#### CLI — `mujarrad-cli`
| Layer | Technology | Notes |
|-------|-----------|-------|
| Runtime | Node.js ≥18 | ESM |
| Language | TypeScript 5 | Compiled to `dist/` |
| CLI framework | Commander 14 | |
| UX | Inquirer, Ora, Chalk, cli-progress | |
| Markdown | unified, remark, gray-matter | |
| Sync | simple-git | Obsidian vault → Mujarrad |
| Logging | Winston + daily-rotate-file | |
| Secrets | @napi-rs/keyring | OS keychain integration |
| API | Axios | Generated from OpenAPI spec |
| Published | npm (`mujarrad`) | Apache 2.0 |

#### Agents — `mujarrad-agents`
Three-layer architecture: **Musghi → Mudawin → Mudrik**
(Planner → Worker → Reviewer pattern)

---

### Wider Platform — `wider-platform`
Next.js 16.1.6 / React 19.2.3 / TypeScript / Tailwind CSS 4 — new iteration of the Wider community platform. Currently a frontend-only skeleton, actively designed via Figma integration (`fetch-figma` script).

---

### Wider Website — `Wider-Website`
Next.js 15 / React 19 / Tailwind / next-intl (i18n) / Framer Motion / Cloudflare Pages.
Marketing/community-facing website, deployed via `@cloudflare/next-on-pages`.

---

### AQWUM-Core
TypeScript / Express 5 / React 19 / Vite 7 — identity and human development product ("Momentum Machine"). Schema controller for the Mujarrad platform. Has three engines to be built (P0 items open).

---

### QUD (Quranic Unified Data) — `QUD`
Python / Jupyter / Pydantic — research-oriented data pipeline and schema system for Quranic text.

### QUD-Graph-Editor
Frontend: React 19 / Vite / TypeScript / @xyflow (React Flow v12) / Zustand / Radix UI / Framer Motion
Backend: FastAPI (Python) — visual graph editor for the QUD knowledge graph.

---

### The People Machine — `the-people-machine`
n8n workflow automation + SmolAgents — AI-driven recruitment automation.

### The Content Machine — `the-content-machine`
Next.js (frontend) + FastAPI (backend) — MOHCAM podcast generator SaaS.

### Munajjam
Python / PyTorch / OpenAI Whisper — Quranic audio synchronisation (speech alignment).

### Wider Agents — `Wider-Agents`
Slack Agent (Phase 1 — specs ready in Wider-Team-Board).

---

### Agentic Infrastructure (Paperclip)
| Component | Technology |
|-----------|-----------|
| Orchestrator | Paperclip (self-hosted, `127.0.0.1:3100`) |
| Database | Embedded PostgreSQL 54329 |
| Model access | OpenRouter |
| Models | Manager: DeepSeek V3.2 Speciale · Worker: Devstral-2512 · Reviewer: Kimi K2 Thinking |
| Agent runtime | Claude Local (this agent), Codex Local |
| Active agents | CEO, CMO, Head of Design, Founding Engineer |

---

## 3. Infrastructure & DevOps

| Concern | Tool / Service |
|---------|---------------|
| Frontend hosting | Vercel (Mujarrad FE), Cloudflare Pages (Wider Website) |
| Backend hosting | Railway / Render (Docker containers) |
| CDN | Cloudflare |
| File storage | AWS S3 |
| Email | Resend |
| Monitoring | Sentry |
| Analytics | PostHog |
| Containerisation | Docker + docker-compose |
| CI/CD | GitHub Actions (in progress) |

---

## 4. Technical Debt

| Item | Severity | Notes |
|------|----------|-------|
| Mujarrad Backend not deployed | **High** | MVP complete but still running locally only |
| Mujarrad Frontend not deployed | **High** | Needs deploy to Vercel |
| DTOs incomplete (25%) | Medium | ~5 of 20 core DTOs still missing on backend |
| AQWUM-Core engines not built | Medium | Core product feature; P0 items unresolved |
| No unified CI/CD pipeline | Medium | Each repo independent; no cross-repo release process |
| Mujarrad class diagram stale (40% accurate) | Low | Docs lag behind implementation |
| mujarrad-agents not integrated | Low | Agent layer designed but not wired to backend |

---

## 5. Top 3 Engineering Priorities — Next 30 Days

### P1 — Deploy Mujarrad to Production
**Why:** MVP is 100% feature-complete but zero production traffic. All further work is wasted until real users can reach it.
**What:** Docker hardening → environment secrets → Railway/Render deploy → smoke tests → Vercel FE deploy → custom domain.

### P2 — Build Slack Agent Phase 1
**Why:** Most immediately valuable product for the Wider Community; specs are complete and sitting idle in `Wider-Team-Board/Phase 1/`. This is the first product that directly serves the 70-member community.
**What:** Implement agent spec from `Wider-Agents/Slack Agent/` → connect to community Slack workspace → heartbeat-driven actions.

### P3 — Unblock AQWUM-Core P0 Issues
**Why:** AQWUM is the identity and human development layer — a dependency for multiple future products. P0 issues are blocking all downstream work.
**What:** Audit open P0 issues → implement the three core engines → wire into Mujarrad schema controller interface.

---

*This document will be kept current. For each new project or major architectural change, update the relevant section.*
