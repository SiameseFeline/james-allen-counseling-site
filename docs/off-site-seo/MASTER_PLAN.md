# Off-Site SEO & AIO Distribution Master Plan — James Allen & Associates

**Site:** [woodlandschristiancounseling.com](https://woodlandschristiancounseling.com/)  
**Niche:** Local licensed Christian counseling practice (The Woodlands, TX — serving Spring, Conroe, Tomball, Magnolia, and North Houston)  
**Growth Stage (as of 2026-12-05):** Early stage (21 indexed pages, 13 GSC clicks / 28 days)  
**NAP (keep 100% identical across every listing):**
- **Name:** James Allen & Associates
- **Address:** 26205 Oak Ridge Drive, Suite 111, The Woodlands, TX 77380
- **Phone:** (281) 413-8063
- **Website:** `https://woodlandschristiancounseling.com/`

---

## 1. Verified Destinations (Allowlist)

Every off-site profile or article must link **only** to live, canonical trailing-slash URLs present in `sitemap.xml`:

| Destination | Canonical URL | Best Off-Site Use |
|---|---|---|
| Homepage | `https://woodlandschristiancounseling.com/` | Primary website link on directories & GBP |
| Services Hub | `https://woodlandschristiancounseling.com/services/` | General counseling directory profiles |
| About James Allen | `https://woodlandschristiancounseling.com/about-james-allen/` | Clinical bio, Psychology Today, LinkedIn, speaking bios |
| Marriage Counseling | `https://woodlandschristiancounseling.com/marriage-counseling/` | Couples & church referral articles |
| Premarital Counseling | `https://woodlandschristiancounseling.com/premarital-counseling/` | Local church wedding / engaged couple guides |
| Divorce Recovery | `https://woodlandschristiancounseling.com/divorce-recovery/` | Divorce support & co-parenting articles |
| Grief & Trauma | `https://woodlandschristiancounseling.com/grief-trauma-counseling/` | Grief & bereavement resources |
| Speaking & Seminars | `https://woodlandschristiancounseling.com/speaking-seminars/` | School, church, and civic organization outreach |
| Visit & Contact | `https://woodlandschristiancounseling.com/visit/` | Local map/citation appointment links |

---

## 2. Practice Boundary & Forbidden Claims

Because James Allen & Associates is a licensed Texas counseling practice (LPC, LMFT, LCDC), **never** include any of the following in off-site copy unless explicitly confirmed in writing by James:

| Forbidden Claim | Why |
|---|---|
| Prescribing or managing psychiatric medication | Counseling complements medical care; physicians/psychiatrists manage medication. |
| "Guaranteed results", "cure", or "100% success" | Clinically inaccurate and violates professional ethics. |
| 24/7 crisis hotline or emergency intake | Office is by appointment only; emergencies must be directed to **911** or **988**. |
| Unverified insurance acceptance, sliding-scale fees, or exact dollar rates | Fees are confirmed on the initial phone call (`(281) 413-8063`). |
| Specific office hours (e.g., "Mon–Fri 9–5") or telehealth/online therapy | Not confirmed on-site; state "By appointment — call (281) 413-8063." |
| Fabricated client testimonials, review counts, or star ratings | Never invent social proof; HIPAA requires explicit consent for any public quote. |

---

## 3. Niche-Adapted Platform Matrix (4 Tiers)

Publish on each platform's **native domain** — never map an off-site platform onto a custom subdomain of `woodlandschristiancounseling.com`.

| Tier | Platform | Role & Angle | Target URL | Priority |
|---|---|---|---|---|
| **1. Local Entity & Clinical** | **Google Business Profile** | Primary local pack entity, NAP, services list, Q&A, link to `/visit/` | `/` | P0 |
| **1. Local Entity & Clinical** | **Psychology Today** | Highest-authority therapist directory in US; verified LPC/LMFT/LCDC bio | `/about-james-allen/` | P0 |
| **1. Local Entity & Clinical** | **Bing Places & Apple Business Connect** | Powers Bing Copilot, Siri, and Apple Maps local entity corroboration | `/` | P0 |
| **2. Christian & Clinical Directories** | **Focus on the Family (Christian Counselors Network)** | Highest-trust Christian counseling referral network | `/marriage-counseling/` | P1 |
| **2. Christian & Clinical Directories** | **ChristianCounselorDirectory.com / AACC** | Faith-aligned clinical directory corroboration | `/services/` | P1 |
| **2. Christian & Clinical Directories** | **GoodTherapy / TherapyDen** | Secondary clinical authority & specialty tags (ADHD, Addiction, Grief) | `/services/` | P1 |
| **3. Anchor Hub & Thought Leadership** | **LinkedIn (Practice Page + James Allen)** | Speaking & seminar outreach for Houston/Woodlands schools, churches, leaders | `/speaking-seminars/` | P2 |
| **3. Anchor Hub & Thought Leadership** | **Google Sites Resource Hub** | Clean public family/marriage/grief FAQ hub (`sites.google.com/view/...`) | `/approach/` | P2 |
| **3. Anchor Hub & Thought Leadership** | **Substack or Medium** | 1–2 standalone practical guides/month (marriage communication, divorce recovery, grief) | Topic-matched service URL | P2 |
| **4. Local Community** | **The Woodlands Area Chamber / Yelp** | Local Montgomery County NAP citation consistency | `/visit/` | P2 |

---

## 4. 3-Month Natural Cadence

- **Month 1 (Foundation & Local Pack):** Claim/verify Google Business Profile, Bing Places, Apple Business Connect, and Psychology Today with 100% consistent NAP + credentials.
- **Month 2 (Faith & Clinical Corroboration):** Submit Focus on the Family Christian Counselors Network, AACC / ChristianCounselorDirectory, GoodTherapy, and Yelp.
- **Month 3 (Editorial & Entity Loop):** Launch LinkedIn practice page + 2 standalone educational guides (1 on marriage/premarital communication, 1 on grief/divorce recovery — ≤ 2 contextual links each), then close the entity loop via `sameAs`.

---

## 5. Closing the Entity Loop (`sameAs` Schema)

Once an **official brand-owned profile** is live and verified (e.g., Psychology Today, LinkedIn Company Page, Focus on the Family profile, Google Sites hub), add its clean canonical URL (no `?utm_` or tracking params) to:
1. `data/off-site-seo-tracking.csv` (`Public? = Yes`, `Published URL` filled in).
2. `"sameAs": [...]` inside the `ProfessionalService` JSON-LD on `index.html`, `about-james-allen/index.html`, and `visit/index.html`.
3. Never add placeholder or unverified URLs to `sameAs`.
