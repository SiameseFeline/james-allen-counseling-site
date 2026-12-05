# Change & Decision Log

Cross-session architectural, SEO, security, and measurement log for `woodlandschristiancounseling.com`.

---

## 2026-12-05 — Full SEO, AIO/GEO, CWV & Security Hardening Pass

### Live GSC Baseline (`2026-11-06` → `2026-12-03`, `sc-domain:woodlandschristiancounseling.com`)
- **Stage:** Early stage (confirmed: 13 clicks / 28 days, 21 total pages in `sitemap.xml`).
- **Indexing:** 5/5 inspected URLs (`/`, `/services/`, `/about-james-allen/`, `/depression-counseling/`, `/divorce-recovery/`) returned `PASS — Submitted and indexed` on Mobile with exact canonical match. Sitemap downloaded `2026-12-04` with 21 submitted, 0 errors, 0 warnings.
- **Early traction on newly launched pages:** `/visit/` (27 impr, pos 6.0), `/services/` (23 impr, pos 5.9), `/single-adult-relationships/` (21 impr, pos 21.2), `/approach/` (20 impr, pos 5.5), `/divorce-recovery/` (19 impr, pos 39.3), `/grief-trauma-counseling/` (13 impr, pos 25.9).
- **Historical data note:** Domain property only records from verification date forward; pre-verification history requires access/export from the previous webmaster's GSC property.

### Decisions Made
1. **No speculative CTR title rewrites yet:** At 13 clicks / 28 days, pages do not have enough click/impression volume to run a valid CTR experiment. Keep titles stable until a 28-day baseline reaches >= 200 impressions on a target query/page band.
2. **Eliminated all 67 internal 301 redirect hops:** GSC showed live split impressions across `/adhd-support` vs `/adhd-support/`, `/family-counseling` vs `/family-counseling/`, `/services` vs `/services/`, and `/about-james-allen` vs `/about-james-allen/`. Fixed all internal links and `data-page` attributes to canonical trailing-slash URLs and locked this in CI (`smoke.yml`).
3. **Strict security headers & zero `innerHTML`:** Hardened `_headers` (`X-Frame-Options: DENY`, `COOP`/`CORP: same-origin`, `object-src 'none'`, `base-uri 'self'`, `form-action 'self'`, `frame-ancestors 'none'`, `upgrade-insecure-requests`), replaced `innerHTML` in `assets/site.js` with safe DOM APIs, cache-busted `site.js?v=2`, and added `rel="noopener noreferrer"` to all 19 external links.
4. **Responsive `srcset` across all 24 images:** Generated `480w`/`640w` variants for all 4 scene photos (`pines-woodlands`, `counselor-listening`, `couple-counseling`, `family-counseling`), cutting mobile image payloads by 48–71%.
5. **Internal link equity & AIO/GEO:** Rewrote `llms.txt` with 22 full Markdown links, added `BreadcrumbList` JSON-LD to all 20 inner pages, expanded `/services/` to 608 words, and lifted minimum inbound internal links from 2 → 5 across all 21 pages.
6. **Off-site `sameAs` deferred until real profiles are live:** Created `docs/off-site-seo/MASTER_PLAN.md`, `data/off-site-seo-tracking.csv`, and `scripts/audit-off-site-content.mjs`. Will wire `"sameAs"` into `ProfessionalService` JSON-LD only after official profiles (GBP, Psychology Today, LinkedIn, etc.) are published and verified.

### Re-Check Schedule (2–4 Weeks: `2026-12-20` → `2027-01-03`)
- [ ] Re-pull 28-day GSC `page` report to confirm split non-trailing-slash URLs (`/adhd-support`, `/family-counseling`, `/services`, `/about-james-allen`) drop to 0 impressions as canonicals consolidate.
- [ ] Check GSC `query` report for rising impressions/clicks on `marriage counseling the woodlands tx`, `couples therapy the woodlands`, `divorce therapist the woodlands`, `family therapy the woodlands tx`, and `men's therapist the woodlands`.
- [ ] Run PageSpeed Insights / Lighthouse on `/` and `/about-james-allen/` (Mobile) to verify LCP, CLS = 0, Security headers, and Agentic Browsing 3/3.
- [ ] Update `data/off-site-seo-tracking.csv` and wire `sameAs` as each Tier 1–2 profile goes live.
