# BuyLoop — deploy

Static, single-page **price-drop, return-deadline and warranty tracker**.

**Live target:** https://buy.zstech.space

## Files

| File | Purpose |
|---|---|
| `index.html` | The entire app — HTML, CSS and JS in one file |
| `CNAME` | `buy.zstech.space` (used automatically by GitHub Pages) |
| `.nojekyll` | Tells GitHub Pages to serve the files as-is |

No build step, no server, no environment variables. Publish the repo root.

## Deploy on Spaceship

1. Connect this GitHub repository in Spaceship Hosting.
2. Framework preset: **Other / Static**.
3. Build command: leave empty.
4. Publish / output directory: `/` (repo root).
5. Add the DNS record Spaceship gives you — normally
   `CNAME  buy  →  <target-from-spaceship>`.
6. Enable HTTPS once DNS resolves.

## GitHub Pages alternative

1. Repo **Settings → Pages**.
2. Source: **Deploy from a branch** → `main` → `/ (root)`.
3. Custom domain should prefill as `buy.zstech.space` from `CNAME`.
4. In DNS, add `CNAME  buy  →  zeeshanshaikh95.github.io`.
5. Enable **Enforce HTTPS**.

## Notes

- Data is stored in the browser (`localStorage`) — nothing is uploaded.
  Use **Wallet → Export backup** to move data between devices.
- Receipt photos are compressed and saved with their item.
- Wallet shows storage usage, a last-backup date, and warnings when storage is full.
- Imports ask for confirmation before replacing current data.
- Sale dates marked **approx.** (Spring, Prime Day, Back to School) are typical dates — confirm with the retailer.
- External request: Google Fonts only.

Tested with Lighthouse: **Accessibility 100 · Best Practices 100 · SEO 100**.
