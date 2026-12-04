# tinyseriesclub

Static website for **Tiny Series Club** (``@tinyseriesclub``) — a personal
project for AI-generated mini-series and short videos.

Live at: <https://tinyseriesclub.markdownfiles.ai>

## Files

| Path | Purpose |
| --- | --- |
| `index.html` | Home page |
| `privacy.html` | Privacy Policy |
| `terms.html` | Terms of Service |
| `styles.css` | Single stylesheet for all pages |
| `assets/logo.svg` | Logo / favicon (replace with real artwork if desired) |
| `CNAME` | Custom domain for GitHub Pages |
| `.nojekyll` | Serve files as-is (skip Jekyll) |
| `robots.txt` | Allow indexing |

Plain HTML and CSS. No build step, no server, no database, no analytics, no
cookies, no sign-in, no third-party scripts or fonts.

## Local preview

```bash
python3 -m http.server 8000
# then open http://localhost:8000
```

## Deploying

Hosted with GitHub Pages, deployed from the default branch root.

1. Cloudflare DNS: `CNAME tinyseriesclub` → `mdfiles.github.io` (**DNS only**,
   not proxied — GitHub needs to terminate TLS for the custom domain).
2. Repository → Settings → Pages: source = deploy from branch, root; custom
   domain `tinyseriesclub.markdownfiles.ai`; then **Enforce HTTPS** once the
   certificate is issued.

## Editing notes

- **Episodes:** `index.html` contains a commented-out `#episodes` section.
  Fill in real TikTok post URLs, then uncomment it.
- **Legal pages:** both are factual descriptions of the project as of the
  "last updated" date. Update them if data practices change (e.g. adding
  analytics or a contact form).
- Keep secrets (API tokens, Composio credentials, private drafts) out of this
  repository. Nothing here requires credentials.
