# JulJones Stock

A phone-friendly web app for a JulJones branch: sell, track stock, pack orders, request food from the main branch and see a branch dashboard. It is a single static site with no build step and no server.

## What it does

- **Sell:** tap items to build an order, take Cash, MoMo or Card, print or share a receipt. Sold-out items can't be sold.
- **Orders:** every sale becomes a ticket with a tick-box per item (chicken, sausage, drinks) so nothing is forgotten, with a waiting timer.
- **Stock:** items, prices and quantities, with low-stock bars and a warning when an item is about to run out.
- **Request:** a message to the main branch (WhatsApp or SMS) with what is needed. An early alert appears when an item will finish within 30 minutes (adjustable). Track each request from Sent to Arrived, add a driver location link, and add delivered items to stock.
- **Dashboard (branch head, PIN):** sales, orders, best sellers, payment mix, busiest hour, daily report to the main branch, backup and restore.

## Run it locally

Open `index.html` in a browser. To test the install and offline features, serve the folder instead:

```
python3 -m http.server 8000
```

then open http://localhost:8000.

## Deploy on GitHub Pages

1. Create a new repository on GitHub (for example `juljones-stock`).
2. Upload all the files in this folder to the repository root (Add file > Upload files).
3. Go to **Settings > Pages**. Under **Build and deployment**, choose **Deploy from a branch**, pick `main` and `/ (root)`, then save.
4. After a minute the site is live at `https://YOUR-USERNAME.github.io/REPOSITORY-NAME/`.

On a phone, open that link in Chrome and choose **Add to Home screen** to install it like an app.

## Updating

Edit `index.html`, upload it again, and change the `CACHE` name in `sw.js` (for example `jj-stock-v2`) so phones pick up the new version.

## Important notes

- **Data is stored on each phone** (browser localStorage). There is no shared database yet. Use the **Copy backup** button on the Dashboard regularly, and use one phone and one browser per branch.
- **The branch head PIN is basic protection only.** It stops casual access, not a determined person.
- **WhatsApp and SMS buttons** open the phone's own apps with the message already written. Nothing is sent automatically.
- **Google Maps:** the Track and Route buttons open Google Maps in a new tab. There is no embedded map or API key.
- The `JULJONES` name, phone number and flame logo belong to the business. The logo here is a simple redraw, not the original artwork.

## Files

| File | Purpose |
| --- | --- |
| `index.html` | The whole app (HTML, CSS and JavaScript) |
| `manifest.webmanifest` | Lets the app be installed on a phone |
| `sw.js` | Offline cache |
| `icon-*.png`, `icon.svg`, `apple-touch-icon.png` | App icons |
| `.nojekyll` | Tells GitHub Pages to serve files as they are |

## Roadmap

- Shared online database with logins for staff, branch heads and the main branch
- Automatic SMS alerts to the main branch
- Live delivery tracking on a Google map
- Stock count and waste log
