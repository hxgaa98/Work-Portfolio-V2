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

## Coming Soon row

In the admin editor, open a project and use **Visibility → Show in Coming Soon row**. Enabled projects appear in a **Coming Soon** rail directly below **Top 10 projects**. When no projects have the toggle enabled, the Coming Soon rail is not rendered.

The toggle is stored in the existing `badge` field using an internal `[COMING_SOON]` marker, so no Supabase schema migration is required. Any custom badge label is preserved.

## Banner image preloading

Featured banner images begin loading as soon as project data is available, while the profile screen is still visible. The first banner is assigned high fetch priority and is decoded before the portfolio is revealed (with a bounded fallback timeout). Remaining hero banners are preloaded so carousel navigation keeps the current banner visible until the next image is ready. Project thumbnails and Top 10 posters are loaded during browser idle time.
