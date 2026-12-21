# CLAUDE.md

Guidance for working on this repo.

## What's here

frdc.info is currently a single static "under construction" page: plain
HTML with inline CSS, no framework, no build step, no npm dependencies. The
old Gatsby 3 site was removed in #27; the real rebuild comes later.

## Folder layout

```
site/                 Everything published to GitHub Pages
  index.html          The page (name, one line, LinkedIn link)
  404.html            Not-found page
  CNAME               frdc.info (keep it)
scripts/check-site.sh Static checks run by CI (bash + python3 only)
docs/decisions.md     Log of notable decisions made in this repo
```

## Check and preview

```sh
./scripts/check-site.sh                          # what the "build" check runs
python3 -m http.server --directory site 8000     # preview at http://localhost:8000
```

## Page rules

- Keep it short: name, one line, LinkedIn. Ask before adding personal details
  (employer, email, phone, location).
- Responsive, accessible (lang, viewport, visible focus, good contrast) and
  readable in light and dark mode (`prefers-color-scheme`).
- No external scripts, fonts or trackers.

## Repo rules

- Keep PRs small and focused on one thing.
- One GitHub issue per branch; branch names should reference the issue.
- No design or hosting changes unless the issue asks for them.
- PRs into `main` must pass the `build` check (`.github/workflows/build.yml`,
  required by ruleset `main-build-check`; keep the job name `build`). No
  human approval is required, so a PR with auto-merge enabled merges as soon
  as the check passes.
- Every PR also gets two comment-only AI reviews (`claude-review.yml`,
  `pr-agent-review.yml`); they never block a merge.
- Pushes to `main` deploy `site/` to GitHub Pages
  (`.github/workflows/deploy-pages.yml`).
