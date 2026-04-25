# Wider Labs — Wikipedia & Google Knowledge Panel Strategy
**Version:** 1.0 | **Date:** 2026-03-11 | **Owner:** PR Head

---

## OVERVIEW

A Wikipedia article and Google Knowledge Panel serve as credibility infrastructure. For enterprise buyers (Marcus persona), seeing a Wikipedia article and a Knowledge Panel when they Google a company is a trust signal. For journalists, it's a quick reference they check before writing. Both require sustained effort and notability from press coverage first.

---

## PREREQUISITE: NOTABILITY

Wikipedia requires "notability" — demonstrated through significant coverage in reliable, independent sources. We cannot create a Wikipedia article until we have:

- [ ] **Minimum:** 3–5 independent references from Tier 1 press (TechCrunch, VentureBeat, Wired, Bloomberg, NYT, MIT Tech Review)
- [ ] **Preferred:** 5–10 references including a mix of news coverage, analyst mentions, and industry publications

**This means:** Focus on press coverage first. The Wikipedia article follows naturally once coverage exists. Attempting to create a Wikipedia article before notability criteria are met will result in deletion.

**Estimated readiness:** 3–6 months post-public beta launch (assuming press strategy executes)

---

## WIKIPEDIA STRATEGY

### Step 1: Monitor for Organic Article Creation
As press coverage builds, someone in the community may create a Wikipedia article naturally. If so:
- Monitor for creation via Google Alert on "site:en.wikipedia.org Wider Labs"
- Review accuracy immediately if created; request corrections through Talk page if needed

### Step 2: Prepare Draft Article (For Submission When Ready)
Draft the article in advance using only verifiable, cited facts.

**Article outline:**

```
== Wider Labs ==

Wider Labs is an American software company that builds collaboration and
knowledge management tools for artificial intelligence and machine learning teams.
[CITATION: press coverage]

=== Overview ===
[Company description, product summary, founding date, location]
[CITATION: press coverage — not our own website]

=== History ===
[Founding, key milestones, funding rounds]
[CITATION: press coverage for each milestone]

=== Products ===
[Wider Platform description — factual only, no marketing language]
[CITATION: product coverage in press or analyst reports]

=== Funding ===
[Funding rounds with amounts and investors, if publicly announced]
[CITATION: press coverage of funding announcement]

=== References ===
[All citations must be to independent, reliable sources]
```

**Wikipedia writing rules:**
- Neutral point of view — no marketing language ("innovative", "revolutionary", "leading")
- Verifiable — every claim must have a citation from an independent source
- No original research — do not add claims that aren't cited elsewhere
- Conflict of interest disclosure — if a Wider employee creates/edits, must disclose in Talk page

### Step 3: Submission
- Submit through Articles for Creation (AfC) process on Wikipedia
- Not via a paid editor (Wikipedia prohibits undisclosed paid editing)
- If article is declined, review feedback and re-submit with stronger sourcing

---

## GOOGLE KNOWLEDGE PANEL STRATEGY

### How Knowledge Panels Are Generated
Google's Knowledge Panel is generated automatically from:
1. Your own website (structured data markup)
2. Wikipedia article (most important source)
3. Social profiles (LinkedIn, Twitter, Crunchbase)
4. Press coverage
5. Google Business Profile (for local business)

### Steps to Claim and Optimize the Knowledge Panel

**Step 1: Create and verify structured data on wider.ai**
Add Organization schema markup to the website (coordinate with engineering):
```json
{
  "@context": "https://schema.org",
  "@type": "Organization",
  "name": "Wider Labs",
  "url": "https://wider.ai",
  "sameAs": [
    "https://twitter.com/WiderLabs",
    "https://linkedin.com/company/wider-labs",
    "https://github.com/WiderLabs",
    "https://en.wikipedia.org/wiki/Wider_Labs"
  ],
  "description": "Wider Labs builds the institutional memory layer for AI teams.",
  "foundingDate": "[Year]",
  "founder": [{"@type": "Person", "name": "[CEO Name]"}]
}
```

**Step 2: Populate all social/directory profiles consistently**
- LinkedIn company page: Complete with accurate description, logo, website, founding date
- Twitter/X: Complete bio with website link
- Crunchbase: Full profile (funding, team, description)
- GitHub (WiderLabs org): Complete org profile
- AngelList: Full company profile

Consistency matters — same description across all platforms.

**Step 3: Claim the Knowledge Panel (once it appears)**
- Once Google generates a panel, verify ownership via Google Search Console (or the "Claim this knowledge panel" button)
- After verification: suggest corrections, add social profile links, update logo

**Step 4: Monitor and maintain**
- Check Knowledge Panel accuracy monthly
- If incorrect information appears: use the "suggest a change" feature or fix source data

---

## TIMELINE

| Milestone | Target Date |
|-----------|-------------|
| Structured data added to wider.ai | Within 30 days of launch |
| All social/directory profiles complete | Within 30 days of launch |
| First Tier 1 press coverage | Beta launch |
| 5+ independent press references | 3–6 months post-launch |
| Wikipedia article submission | 4–6 months post-launch |
| Knowledge Panel verified | 6+ months post-launch |

---

*Last updated: 2026-03-11 by PR Head*
