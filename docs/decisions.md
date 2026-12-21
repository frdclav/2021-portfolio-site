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
