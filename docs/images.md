# Image Workflow & Standards

This site is pure static HTML served directly from the repo root by Cloudflare Pages. All images served to visitors live in `assets/img/`, while raw high-resolution master originals stay locally in `assets/img-src/` (gitignored so multi-megabyte masters are never deployed to the CDN).

## Master Original Specs

| Image type | Ideal resolution | Minimum | Framing notes |
|---|---|---|---|
| Portrait headshot (`james-allen`) | `3200 × 4000` (4:5) | `2400 × 3000` | 12–15% headroom above hair, full shoulders/mid-torso, eyes ~35–40% from top |
| Landscape scene photos | `3000 × 2000` (3:2) | `2400 × 1600` | Clean natural lighting, focal point centered |

Accepted master formats: `.png`, `.jpg`, `.jpeg`, `.tif`, `.tiff`.

## Replacing or Regenerating the Portrait Headshot

1. Drop the uncropped master into `assets/img-src/james-allen.png` (or `.jpg`).
2. Run the build script (uses native macOS `sips`, zero dependencies):
   ```bash
   ./scripts/build-images.sh
   ```
3. This regenerates:
   - `assets/img/james-allen.jpg` (`1200 × 1500`, main hero)
   - `assets/img/james-allen-960.jpg` (`960 × 1200`, retina mobile/desktop)
   - `assets/img/james-allen-640.jpg` (`640 × 800`, mobile/tablet)
   - `assets/img/james-allen-480.jpg` (`480 × 600`, small phones)
   - `assets/img/james-allen-og.jpg` (`1200 × 630`, Open Graph / Twitter share card centered on `#F7F4EE`)
4. Commit only the generated files in `assets/img/` (never `assets/img-src/`).

## HTML & CSS Rules (Enforced by CI)

Every `<img>` added to any page must include:
- `width` and `height` matching the image's natural pixel dimensions (prevents CLS).
- Descriptive `alt` text.
- `decoding="async"`.
- `fetchpriority="high"` on above-the-fold hero images; `loading="lazy"` on below-the-fold images.
- Keep every file in `assets/img/` under **400 KB** and in true JPEG/PNG/WebP/SVG format.
- When updating `assets/style.css`, bump its query string (e.g. `?v=3` → `?v=4`) if you need immediate cache invalidation across returning visitors.
