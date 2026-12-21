# frdc.info

Source for [frdc.info](https://frdc.info). For now it's a single
under-construction page while a new site is built.

- `site/` is what gets published: `index.html`, `404.html` and `CNAME`.
- `scripts/check-site.sh` runs the static checks used by CI.
- Pushes to `main` deploy `site/` to GitHub Pages
  (`.github/workflows/deploy-pages.yml`).

Preview locally with any static server, for example:

```sh
python3 -m http.server --directory site 8000
```
