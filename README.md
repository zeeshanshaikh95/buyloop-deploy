# BuyLoop — deploy

Static, single-page **price-drop, return-deadline and warranty tracker**.

**Live target:** https://buy.zstech.space

## Files

| File | Purpose |
|---|---|
| `index.html` | The entire app — HTML, CSS and JS in one file |
| `Dockerfile` | Nginx image for Spaceship Hyperlift / any container host |
| `nginx.conf.template` | Listens on `$APPLICATION_PORT` (default 8080) and serves `index.html` |
| `.dockerignore` | Keeps the container image small |
| `CNAME` | `buy.zstech.space` (used automatically by GitHub Pages) |
| `.nojekyll` | Tells GitHub Pages to serve the files as-is |

No build step; one optional environment variable (`APPLICATION_PORT`).

## Deploy on Spaceship Hyperlift (GitHub)

1. In Spaceship, open **Hyperlift** and connect your GitHub account.
2. Select the **`zeeshanshaikh95/buyloop-deploy`** repository, branch **`main`**.
3. Dockerfile path: **`/Dockerfile`**.
4. Deploy. The container listens on **`APPLICATION_PORT`**, default **8080**.
   If you change it, set the same port under Hyperlift → Environment variables.
5. Add the custom domain **`buy.zstech.space`** in Hyperlift and apply the
   DNS target Spaceship shows. Spaceship manages SSL.
6. If Spaceship shows a `.hyperlift.io` URL, open it to confirm the app loads.

Local container check (optional):

```sh
docker build -t buyloop-deploy .
docker run --rm -p 8080:8080 buyloop-deploy
# open http://localhost:8080
```

## Deploy on Spaceship Web Hosting (cPanel)

1. Download the repo (or clone it).
2. Open **cPanel → File Manager** for the domain.
3. Upload **`index.html`** to the domain's document root
   (Spaceship's guide says the domain's folder, not always `public_html`).
4. Visit `https://buy.zstech.space`; enable the free SSL if needed.

## GitHub Pages alternative

1. Repo **Settings → Pages**.
2. Source: **Deploy from a branch** → `main` → `/ (root)`.
3. Custom domain should prefill as `buy.zstech.space` from `CNAME`.
4. In Spaceship DNS, add `CNAME  buy  →  zeeshanshaikh95.github.io`.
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
