#!/usr/bin/env node
// Audit off-site SEO tracking CSV and any Markdown drafts in docs/off-site-seo/assets/.
// Usage: node scripts/audit-off-site-content.mjs
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const SITEMAP = path.join(ROOT, "sitemap.xml");
const CSV_PATH = path.join(ROOT, "data/off-site-seo-tracking.csv");
const ASSETS_DIR = path.join(ROOT, "docs/off-site-seo/assets");

const REQUIRED_HEADER = [
  "Platform",
  "Account",
  "Asset Title",
  "Published URL",
  "Publication Date",
  "Primary Keyword",
  "Secondary Keywords",
  "Target URL",
  "Anchor Text",
  "Public?",
  "Indexed?",
  "Impressions",
  "Clicks",
  "Referral Visits",
  "Notes",
];

const FORBIDDEN_PATTERNS = [
  /\bprescrib(e|es|ing|ed)\s+(medication|meds|antidepressants|stimulants)\b/i,
  /\b100%\s+(success|guaranteed|cure)\b/i,
  /\bguaranteed\s+(results|recovery|cure)\b/i,
  /\b24\/7\s+(counseling|therapy|office)\b/i,
  /\b281-363-2775\b/,
  /\b26600\s+Oak\s+Ridge\b/i,
];

const errors = [];

// 1. Load verified destinations from sitemap.xml
const sitemapXml = fs.readFileSync(SITEMAP, "utf8");
const verifiedUrls = new Set(
  [...sitemapXml.matchAll(/<loc>(https:\/\/woodlandschristiancounseling\.com\/[^<]*)<\/loc>/g)].map(
    (m) => m[1]
  )
);
if (verifiedUrls.size === 0) {
  errors.push("sitemap.xml: no <loc> URLs found");
}

// 2. Validate tracking CSV
if (!fs.existsSync(CSV_PATH)) {
  errors.push("Missing data/off-site-seo-tracking.csv");
} else {
  const lines = fs.readFileSync(CSV_PATH, "utf8").trim().split(/\r?\n/);
  const header = lines[0].split(",");
  if (header.join(",") !== REQUIRED_HEADER.join(",")) {
    errors.push(`CSV header mismatch.\n  Got:      ${header.join(",")}\n  Expected: ${REQUIRED_HEADER.join(",")}`);
  }
  const targetIdx = REQUIRED_HEADER.indexOf("Target URL");
  const pubIdx = REQUIRED_HEADER.indexOf("Published URL");
  for (let i = 1; i < lines.length; i++) {
    const cols = lines[i].split(",");
    if (cols.length !== REQUIRED_HEADER.length) {
      errors.push(`CSV row ${i + 1}: expected ${REQUIRED_HEADER.length} columns, got ${cols.length}`);
      continue;
    }
    const target = cols[targetIdx].trim();
    if (!verifiedUrls.has(target)) {
      errors.push(`CSV row ${i + 1}: Target URL not in sitemap.xml: ${target}`);
    }
    const pubUrl = cols[pubIdx].trim();
    if (pubUrl && (pubUrl.includes("utm_") || pubUrl.includes("/edit"))) {
      errors.push(`CSV row ${i + 1}: Published URL contains tracking params or /edit: ${pubUrl}`);
    }
  }
  console.log(`CSV OK: ${lines.length - 1} planned/published rows verified against ${verifiedUrls.size} sitemap URLs.`);
}

// 3. Validate any Markdown drafts under docs/off-site-seo/assets/
if (fs.existsSync(ASSETS_DIR)) {
  const walk = (dir) =>
    fs.readdirSync(dir, { withFileTypes: true }).flatMap((ent) =>
      ent.isDirectory() ? walk(path.join(dir, ent.name)) : [path.join(dir, ent.name)]
    );
  const drafts = walk(ASSETS_DIR).filter((f) => f.endsWith(".md"));
  for (const draft of drafts) {
    const text = fs.readFileSync(draft, "utf8");
    const rel = path.relative(ROOT, draft);
    for (const pat of FORBIDDEN_PATTERNS) {
      if (pat.test(text)) {
        errors.push(`${rel}: matched forbidden claim pattern ${pat}`);
      }
    }
    const siteLinks = [...text.matchAll(/https:\/\/woodlandschristiancounseling\.com\/[^\s)"'>]*/g)].map(
      (m) => m[0]
    );
    if (siteLinks.length > 2) {
      errors.push(`${rel}: exceeds 2-link cap (${siteLinks.length} links to main domain)`);
    }
    for (const url of siteLinks) {
      if (!verifiedUrls.has(url)) {
        errors.push(`${rel}: links to unverified URL not in sitemap.xml: ${url}`);
      }
    }
    const words = text.replace(/[#>*`_\-\[\]\(\)]/g, " ").trim().split(/\s+/).length;
    if (words < 350) {
      errors.push(`${rel}: below 350-word standalone quality bar (${words} words)`);
    }
  }
  console.log(`Drafts checked: ${drafts.length}.`);
}

if (errors.length > 0) {
  console.error("Off-site SEO audit FAILED:\n" + errors.map((e) => ` - ${e}`).join("\n"));
  process.exit(1);
}
console.log("Off-site SEO audit PASSED.");
