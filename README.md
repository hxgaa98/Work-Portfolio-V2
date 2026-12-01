# Work-Portfolio-V2

Bootstrap portfolio with a modern streaming-inspired interface.

## Bootstrap loading fix

Bootstrap CSS, Bootstrap Icons, and `bootstrap.bundle.min.js` are embedded directly in `index.html`. The Bootstrap bundle executes before the portfolio application, so `window.bootstrap.Modal` is available when initialization runs. No CDN or `vendor/` directory is required for the public page.

## Files

- `index.html` — corrected, self-contained public portfolio layout
- `admin.html` — Supabase-backed portfolio editor
- `projects.json` — local public-data fallback
- `config.js` — Supabase public client configuration

## Run locally

Serve this folder through a local web server:

```bash
python3 -m http.server 8000
```

Then open `http://localhost:8000`.
