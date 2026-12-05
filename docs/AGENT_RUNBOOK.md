# Agentic SEO, AIO & Hardening Runbook

Standing operating procedure for `woodlandschristiancounseling.com` (`sc-domain:woodlandschristiancounseling.com`). Follow this runbook on every scheduled check-in and event-driven update.

---

## 1. Bi-Monthly Automated Check-In (1st & 15th, 9:00 AM)

**Cron:** `0 9 1,15 * *`

Execute in order:
1. **Pull live GSC data (`gsc-readonly` MCP)** for `sc-domain:woodlandschristiancounseling.com`:
   - `gsc_search_analytics` (last 28 days, `dimensions: ["query"]`, `rowLimit: 100`)
   - `gsc_search_analytics` (last 28 days, `dimensions: ["page"]`, `rowLimit: 100`)
   - `gsc_list_sitemaps`
   - `gsc_inspect_url` on any URL with 0 impressions that was added in the last 30 days, or any URL flagged with a drop/warning.
2. **Compare against prior baseline** in `docs/DECISIONS.md`:
   - Total 28-day clicks (headline metric) and top queries.
   - Confirm split non-trailing-slash URLs (`/adhd-support`, `/family-counseling`, `/services`, `/about-james-allen`) trend down to 0 impressions.
   - Check `sitemap.xml` errors/warnings (must stay 0).
3. **Apply the Growth-Stage & Anomaly Gate (`seo-growth-stage-strategy` + `seo-health-monitoring`):**
   - **Indexing error or sudden broad drop?** → Escalate to `indexing-crawl-health-audit` or `traffic-drop-diagnosis`, stage a fix branch, and alert the user.
   - **New near-miss query (avg pos 8–20, rising impressions)?** → Run duplicate-intent check against existing 21 pages; log validated candidates in `docs/DECISIONS.md`.
   - **Page hits ≥200 impressions at stable pos 3–15 with below-median CTR?** → Propose a controlled `ctr-snippet-optimization` pilot (never bulk-rewrite titles without approval).
   - **Healthy / normal early-stage noise?** → Output a concise 10-line summary and **make zero unnecessary code edits**.
4. **Surface next off-site step:** Read `data/off-site-seo-tracking.csv` and highlight the next 1–2 unpublished Tier 1–2 profiles or guides due.
5. **Log the dated snapshot** in `docs/DECISIONS.md` (stage on a branch if changes are made, or summarize directly if read-only check-in).

---

## 2. Event-Driven 1-Line Triggers

### Trigger A — `"Published <Platform>: <URL>"`
1. Strip tracking/referral query parameters (`?utm_*`, `?r=*`, `/edit*`) to get the clean canonical URL.
2. Update the matching row in `data/off-site-seo-tracking.csv` (`Published URL`, `Publication Date`, `Public? = Yes`).
3. If the profile is an official brand-owned entity (Psychology Today, Focus on the Family, LinkedIn Practice Page, Google Sites hub, etc.), add it to `"sameAs": [...]` inside `ProfessionalService` JSON-LD on `index.html`, `about-james-allen/index.html`, and `visit/index.html`.
4. Run `node scripts/audit-off-site-content.mjs` + all local `smoke.yml` checks, and stage on a clean branch (`feat/sameas-<platform>`).

### Trigger B — `"Draft the next off-site guide"`
1. Pick the next unpublished editorial row in `data/off-site-seo-tracking.csv` (Substack, Google Sites, LinkedIn).
2. Draft a standalone ≥450-word AIO-structured guide in `docs/off-site-seo/assets/<nn>-<platform>/` (2–3 sentence direct answer opening, clean `H2`/`H3`, ≤2 contextual links to verified `sitemap.xml` URLs, zero forbidden clinical claims).
3. Run `node scripts/audit-off-site-content.mjs` to verify zero policy violations before handing off to publish.

### Trigger C — `"Add office hours / email / testimonials: <details>"`
1. Verify exact user-provided details (never fabricate hours, fees, or reviews).
2. Update `visit/index.html`, `index.html`, service Visit cards, and `ProfessionalService` JSON-LD (`openingHoursSpecification` / `email`), run all `smoke.yml` checks, and stage on a clean branch.
