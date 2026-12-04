# BuyLoop — deploy

Static, single-page **price-drop, return-deadline and warranty tracker**.

**Live at:** https://buy.zstech.space  
**Status:** GitHub Pages enabled from `main` / root; custom domain configured.
DNS record still needs to be added in Spaceship (see below).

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
| `index.html` | The entire app — HTML, CSS and JS in one file |
| `CNAME` | `buy.zstech.space` (GitHub Pages custom domain) |
| `.nojekyll` | Tells GitHub Pages to serve the files as-is |
| `Dockerfile` | Nginx image for Spaceship Hyperlift (alternative) |
| `nginx.conf.template` | Listens on `$APPLICATION_PORT` (default 8080) |
| `.dockerignore` | Keeps the container image small |

No build step. GitHub Pages serves `index.html` directly.

## GitHub Pages

Already configured:

1. Build source: `main` branch, `/` (root).
2. Custom domain: `buy.zstech.space` (from `CNAME`).
3. Add the DNS record above.
4. Once GitHub issues the certificate, turn on **Enforce HTTPS**.

## Spaceship Hyperlift (alternative)

1. Hyperlift → connect GitHub → select `zeeshanshaikh95/buyloop-deploy`, branch `main`.
2. Dockerfile path: `/Dockerfile`.
3. Deploy; the container listens on `APPLICATION_PORT` (default 8080).
4. Add `buy.zstech.space` as the custom domain and use the DNS target Spaceship shows.

## Spaceship Web Hosting / cPanel (alternative)

Upload `index.html` to the domain's document root and enable SSL.

## Notes

- Data is stored in the browser (`localStorage`) — nothing is uploaded.
  Use **Wallet → Export backup** to move data between devices.
- Receipt photos are compressed and saved with their item.
- Wallet shows storage usage, a last-backup date, and warnings when storage is full.
- Imports ask for confirmation before replacing current data.
- Sale dates marked **approx.** (Spring, Prime Day, Back to School) are typical dates — confirm with the retailer.
- External request: Google Fonts only.

Tested with Lighthouse: **Accessibility 100 · Best Practices 100 · SEO 100**.
