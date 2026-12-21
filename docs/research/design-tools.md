# Design tools for the site rebuild

Research for [#29](https://github.com/frdclav/2021-portfolio-site/issues/29).
Checked against each tool's own docs on 2026-12-21. Prices and limits move,
so re-check before paying for anything.

**Context:** the rebuild is pencilled in as Astro, built with Claude Code on
a MacBook Air, on a personal Claude plan (no Team/Enterprise). Nothing here
has been installed or signed up for.

## Shortlist (ranked)

| # | Tool | Why | Cost | Setup |
|---|------|-----|------|-------|
| 1 | **frontend-design** plugin (Anthropic) | Makes Claude pick a real design direction (type, colour, motion, layout) before coding, instead of generic defaults. Biggest quality lift for the least effort. | Free | One command |
| 2 | **Playwright MCP** | Lets Claude open the dev server, screenshot pages at phone/desktop sizes and in dark mode, and fix what it sees. Closes the "it builds but looks wrong" loop. | Free, open source | One command, needs Node |
| 3 | **Claude Design** (+ `/design` in Claude Code) | Explore layouts and visual directions on a canvas before any code, then hand the chosen one to Claude Code. | Included on paid plans (beta); uses the same usage limits as Claude Code | Nothing to install |
| 4 | **Astro Docs MCP** | Gives Claude current Astro docs, so it stops guessing at APIs during the rebuild. | Free, hosted by Astro | One command |
| 5 | **Axe Accessibility** plugin + **Lighthouse CI** action | Axe lets Claude scan and fix accessibility issues while building; Lighthouse CI scores each PR for performance and accessibility. | Axe: free plan (account needed). Lighthouse CI: free | Axe: plugin + free account. Lighthouse: one workflow file |

### Setup steps

Run in Claude Code on the Mac, inside the repo, when the design phase starts.

1. **frontend-design**
   - `/plugin install frontend-design@claude-plugins-official`
   - Same marketplace as the Figma plugin; the skills.sh listing also shows
     `npx skills add https://github.com/anthropics/claude-plugins-official --skill frontend-design`.
   - It activates on its own when you ask Claude to build UI.
2. **Playwright MCP**
   - `claude mcp add playwright npx @playwright/mcp@latest`
   - Useful flags: `--device "iPhone 15"` or `--mobile` for phone views.
   - Playwright's docs now suggest `playwright-cli` as the lighter option for
     coding agents; try MCP first, switch if it eats too much context.
3. **Claude Design**
   - Open it in Claude (on by default for Pro and Max), or start from a Claude
     Code session with `/design`.
   - `/design-sync` pulls a design system (from a GitHub repo, design files or
     uploads) so new designs start from it.
4. **Astro Docs MCP**
   - `claude mcp add --transport http astro-docs https://mcp.docs.astro.build/mcp`
5. **Accessibility and performance checks**
   - Axe: `/plugin install axe-accessibility`, then make a free Deque account.
   - Lighthouse CI: add a workflow using `treosh/lighthouse-ci-action@v13`
     pointed at the Pages URL or a local build, with a `budget.json`. Reports
     on temporary public storage are deleted after 7 days.

## Also considered

- **Figma MCP / Figma plugin** — strong if you design in Figma first. Install
  with `claude plugin install figma@claude-plugins-official` (or the remote
  server at `https://mcp.figma.com/mcp`). Catch: on the free Starter plan the
  read tools are capped at 20 calls a month; a Professional Full seat
  (about $16/month) gives 5,000 a day, a Dev seat (about $12/month) 200 a day.
  Writing to the canvas needs a paid plan. Worth it only if Figma becomes the
  source of truth; Claude Design covers exploration without the extra cost.
- **Chrome DevTools MCP** (Google) — live browser with performance traces.
  Overlaps Playwright; pick it instead if performance tuning matters more
  than screenshots. Install:
  `/plugin marketplace add ChromeDevTools/chrome-devtools-mcp` then
  `/plugin install chrome-devtools-mcp@chrome-devtools-plugins`.
- **Visual regression in CI** — Playwright's built-in screenshot comparison
  is free and enough for a small site. Argos adds a PR review UI (free Hobby
  plan up to 5,000 screenshots a month). Add once the design settles.
- **shadcn MCP** — browses and installs components from shadcn registries.
  Needs a `components.json` and is built around React + Tailwind, so it only
  fits if the Astro site uses React islands with shadcn.
- **Adobe connector** — already connected to the Claude account. Handy for
  font recommendations and type pairings, and for cleaning up portfolio
  images (background removal, crops). Not a site-building tool.
- **Canva connector** — aimed at marketing graphics and decks; low fit for a
  hand-built site.

## Suggested order

1. Before designing: frontend-design + Astro Docs MCP.
2. While exploring: Claude Design for two or three directions, hand the pick
   to Claude Code.
3. While building: Playwright MCP for visual checks, Axe for accessibility.
4. Once stable: Lighthouse CI, then visual regression if wanted.

## Sources

- Frontend Design plugin: https://claude.com/marketplace/plugins/frontend-design
- frontend-design skill listing: https://www.skills.sh/anthropics/claude-plugins-official/frontend-design
- Playwright MCP: https://playwright.dev/docs/getting-started-mcp
- Claude Design update (2026-06-17): https://claude.com/blog/claude-design-stays-on-brand-for-daily-work
- Astro and AI tools: https://docs.astro.build/en/guides/build-with-ai/
- Axe MCP Server free plan (2026-11-16): https://www.deque.com/blog/axe-mcp-server-now-has-a-free-plan/
- Lighthouse CI action: https://github.com/treosh/lighthouse-ci-action
- Figma MCP guide: https://github.com/figma/mcp-server-guide
- Figma MCP access: https://help.figma.com/hc/en-us/articles/32132100833559
- Figma MCP rate limits: https://developers.figma.com/docs/figma-mcp-server/rate-limits-access/
- Figma pricing summary: https://www.activepieces.com/blog/figma-pricing-2026-plans-seats-and-billing-costs
- Chrome DevTools MCP: https://developer.chrome.com/blog/chrome-devtools-mcp
- Argos and Playwright: https://argos-ci.com/blog/playwright-mcp-visual-testing
- shadcn MCP: https://ui.shadcn.com/docs/mcp
