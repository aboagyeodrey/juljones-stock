#!/usr/bin/env bash
# Run from the root of your cloned repository, after copying the new files in.
# Creates a clean commit history in logical steps instead of one big upload.
set -e
git add index.html style.css
git commit -m "Add app shell and styles"
git add app.js
git commit -m "Add sales, stock, orders, requests and dashboard logic"
git add manifest.webmanifest sw.js icon.svg icon-192.png icon-512.png icon-maskable-512.png apple-touch-icon.png .nojekyll
git commit -m "Add PWA manifest, icons and offline cache"
git add package.json package-lock.json tests
git commit -m "Add behaviour tests with jsdom"
git add .github
git commit -m "Add GitHub Actions workflow to run tests"
git add README.md LICENSE .gitignore
git commit -m "Add README, MIT license and gitignore"
git log --oneline
