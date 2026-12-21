# Decisions

A short log of notable decisions made in this repo and why.

## 2026-12-21 — Repo cleanup for AI dev workflow (#18)

- Added `CLAUDE.md`, `.github/ISSUE_TEMPLATE/task.md`, and this decisions log
  so an AI coding agent has clear context, a consistent issue format, and a
  place to record decisions.
- Stopped committing Gatsby's `public/` build output and `.DS_Store` files;
  both are now git-ignored. They were previously tracked, which bloated the
  repo and caused noisy diffs on every build.
- Removed the unused `gatsby-plugin-gatsby-cloud` plugin (the site is not
  hosted on Gatsby Cloud).
- Did not upgrade Gatsby, React, or Bootstrap, and made no design or hosting
  changes — out of scope for this cleanup.

## 2026-12-21 — CI build check + auto-merge, no required approval (#20)

- Claude Ship (automated PR review/approval) needs a Team or Enterprise
  Claude plan; this account is on Pro, so it's not available. Went with
  free, GitHub-native automation instead: a build check plus auto-merge.
- Added `.github/workflows/build.yml`, which runs `npm ci && npm run build`
  on Node 16 for every PR into `main` and on pushes to `main`.
- The branch ruleset on `main` requires that build check but does **not**
  require any approvals. There's one maintainer, and GitHub never counts a
  PR author's own approval, so a required-approval rule would block
  auto-merge forever. The tradeoff: PRs merge on green CI with no review
  step. Revisit if a second maintainer joins, or if Claude Ship becomes
  available (e.g. a plan upgrade).
- Enabled `allow_auto_merge` on the repo so PRs can opt into auto-merge.
- Branch ruleset `main-build-check` on `main` is active: requires a PR with
  0 approvals and the `build` check. Verified end-to-end with a throwaway
  PR that auto-merged once its build check passed.

## 2026-12-21 — Automatic AI review on every PR, comment-only (#25)

- Added two review workflows that run side by side on every PR into `main`:
  - `claude-review.yml`: the Claude Code GitHub Action with the
    `code-review` plugin, authenticated with a `CLAUDE_CODE_OAUTH_TOKEN`
    secret so it runs on the owner's Claude plan (works on Pro; Claude's
    managed Code Review product needs Team or Enterprise).
  - `pr-agent-review.yml`: open-source PR-Agent on Gemini
    (`gemini-3.8-flash`, falling back to `gemini-3.5-flash-lite` when
    Gemini is busy) with a `GEMINI_API_KEY` secret from Google AI
    Studio. Gemini's free tier lets Google use the prompts to improve its
    products; acceptable because this repo is public.
- Both are comment-only: a finding never fails the check, so neither can
  block a merge on its own. Blocking on findings would need an extra,
  untested failing step; left out until the reviews prove useful.
- Both skip cleanly (job passes with a notice) until their secret is added.
- Considered and skipped: Copilot code review (needs a paid Copilot plan,
  comment-only), CodeRabbit and Sourcery (free only for public repos),
  GitHub Models (retired July 2026), Gemini Code Assist's free GitHub app
  (shut down July 2026), and a self-hosted runner on the home 3090
  (GitHub advises against self-hosted runners on public repos).
- Fork PRs get no secrets, so they get no AI review.

## 2026-12-21 — Host frdc.info on GitHub Pages

- Added `.github/workflows/deploy-pages.yml`: on every push to `main` (and
  on manual run) it builds the Gatsby site on Node 16 and publishes
  `public/` with `actions/deploy-pages`. Puts the current site live ahead of
  the Astro rebuild.
- Added `static/CNAME` (`frdc.info`); Gatsby copies it into `public/`. With
  Actions-based Pages the custom domain is really set in repo Settings →
  Pages, so the file is a record of intent rather than the source of truth.
- DNS stays at Squarespace (Google Cloud DNS nameservers). The old Netlify
  site that used to serve frdc.info is being retired.
- Repo is public, so Pages is free.

## 2026-12-21 — Replace the old site with an under-construction page (#27)

- frdc.info was serving the 2021 Gatsby site. Replaced it with one static
  page in `site/` (name, a one-line under-construction note, a LinkedIn
  link) plus a small `404.html`, until the real rebuild.
- Removed the Gatsby app: `src/`, `static/`, `gatsby-*.js`, `package.json`
  and `package-lock.json`. Plain HTML with inline CSS needs no build step
  and no dependencies, and drops Gatsby 3's Node 12–16 requirement.
- Moved `CNAME` from `static/` to `site/`.
- The required `build` check now runs `scripts/check-site.sh` (files exist,
  CNAME is `frdc.info`, each page has lang/title/viewport, tags are
  balanced). Job name stays `build` so ruleset `main-build-check` still
  matches.
- `deploy-pages.yml` runs the same checks and publishes `site/` instead of
  Gatsby's `public/`.
- Old paths such as `/portfolio` now get the 404 page with a link home.
