# Work-Portfolio-V2

Bootstrap portfolio with a modern streaming-inspired interface. Bootstrap and Bootstrap Icons are vendored under `vendor/` so the layout works without a CDN.

## Files
- `index.html` — public responsive portfolio
- `admin.html` — Supabase-backed portfolio editor
- `projects.json` — local data fallback
- `config.js` — Supabase public client configuration

## Run locally
Serve this folder through a local web server (do not open `index.html` directly):

```bash
python3 -m http.server 8000
```

Then open `http://localhost:8000`.
