# BuyLoop — deploy

Static, single-page **price-drop, return-deadline and warranty tracker**, plus SEO content pages.

**Live at:** https://buy.zstech.space  
**Status:** GitHub Pages enabled from `main` / root; custom domain configured. DNS record still needs to be added in Spaceship.

## DNS record (Spaceship)

In Spaceship → **zstech.space** → **DNS / Advanced DNS**, add:

| Type | Host | Value | TTL |
|---|---|---|---|
| `CNAME` | `buy` | `zeeshanshaikh95.github.io` | 3600 (or default) |

- Use `buy` (or `buy.zstech.space`) as the host, depending on Spaceship's form.
- Remove any existing `A`/`AAAA`/`CNAME` record for `buy`.
- Do not proxy this record (DNS-only).
- After DNS resolves, enable **Enforce HTTPS** in GitHub → Settings → Pages.

## Files

| File | Purpose |
|---|---|
| `index.html` | The app plus home-page SEO content |
| `assets/site.css` | Shared styles for the guide pages |
| `price-drop-tracker/` | Guide: price drop tracker and price adjustments |
| `return-deadline-tracker/` | Guide: return windows and deadlines |
| `warranty-tracker/` | Guide: warranty expiry and claims |
| `gift-card-tracker/` | Guide: gift card balances and expiry |
| `store-price-adjustment-policies/` | Store comparison page (9 retailers) |
| `robots.txt` | Crawl rules and sitemap location |
| `sitemap.xml` | Indexable URLs |
| `og-image.png` | Social preview image (1200×630) |
| `favicon.svg`, `favicon-32.png`, `apple-touch-icon.png`, `icon-192.png`, `icon-512.png` | Icons and manifest assets |
| `site.webmanifest` | PWA/install metadata |
| `404.html` | Branded not-found page |
| `CNAME` | `buy.zstech.space` (GitHub Pages custom domain) |
| `.nojekyll` | Tells GitHub Pages to serve files as-is |
| `Dockerfile`, `nginx.conf.template`, `.dockerignore` | Optional Spaceship Hyperlift container |

No build step. GitHub Pages serves the files directly.

## GitHub Pages

Already configured:

1. Build source: `main` branch, `/` (root).
2. Custom domain: `buy.zstech.space`.
3. Add the DNS record above.
4. Once GitHub issues the certificate, turn on **Enforce HTTPS**.

## SEO

Implemented:

- Unique titles, meta descriptions, canonicals and Open Graph/Twitter tags on every page.
- One keyword-focused H1 per page; descriptive H2/H3 structure.
- JSON-LD: `WebApplication`, `FAQPage`, `Article`, `BreadcrumbList`.
- Crawlable content targeting:
  - price drop tracker
  - price adjustment / price match
  - return deadline tracker / return window
  - warranty tracker / warranty expiry
  - gift card and store credit tracker
  - store-specific price adjustment and return policies
- Internal links between the app, guides and store-policy page.
- `robots.txt`, `sitemap.xml`, favicon, web manifest, 404 page.
- Mobile-friendly, accessible (Lighthouse 100/100/100) and fast.

Next steps outside the repo:

1. Verify the domain in **Google Search Console** (DNS TXT record is easiest with Spaceship).
2. Submit `https://buy.zstech.space/sitemap.xml`.
3. Repeat in **Bing Webmaster Tools**.
4. Request indexing for the home page and each guide.
5. Earn backlinks from relevant communities, tool lists and store-deal sites.
6. Publish store-specific pages (Amazon, Target, Walmart, etc.) and update policies quarterly.

Ranking #1 is not guaranteed. The site is now technically indexable and targets winnable long-tail searches first.

## Spaceship Hyperlift (alternative)

1. Hyperlift → connect GitHub → select `zeeshanshaikh95/buyloop-deploy`, branch `main`.
2. Dockerfile path: `/Dockerfile`.
3. Deploy; the container listens on `APPLICATION_PORT` (default 8080).
4. Add `buy.zstech.space` as the custom domain and use the DNS target Spaceship shows.

## Notes

- Data is stored in the browser (`localStorage`) — nothing is uploaded.
- Receipt photos are compressed and saved with their item.
- Wallet shows storage usage, a last-backup date, and warnings when storage is full.
- Imports ask for confirmation before replacing current data.
- Sale dates marked **approx.** are typical dates — confirm with the retailer.
- External request: Google Fonts only.

Tested with Lighthouse: **Accessibility 100 · Best Practices 100 · SEO 100** (app and guide pages).
