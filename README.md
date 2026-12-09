# pokumekachi.vercel.app

Source code for [pokumekachi.vercel.app](https://pokumekachi.vercel.app).

Started in June 2026 as an endpoint for curling a bootstrap script, went through a heavy sloppified phase in November (Pico CSS, Tailwind, Lenis, custom morph/scroll helpers, 9 AI iterations), and got minimalized down to a lean, prerender-friendly setup with dual Vercel + Docker deployment (you can still curl the bootstrap script though).

## how it works

- **CLI + browser split on `/`** — `src/routes/+server.ts` checks `User-Agent` and returns a shell snippet to download a remote Gist script into a runnable temp file (avoiding pipe TTY issues) for `curl`/`wget`/`httpie`, while browsers hit `+page.svelte` (`prerender = false`).
- **Content & prerendering** — Data and `blogs/*.md` live in `src/lib/content/`. Posts are bundled via `import.meta.glob` and parsed with `marked`; dynamic routes use `prerender = 'auto'` with `entries()`, alongside a generated `sitemap.xml`.
- **Styling & motion** — Loaded directly from `@sveti/blades` CDN in `src/app.html` instead of a CSS pipeline. `PageTransition.svelte` wires `document.startViewTransition` into `onNavigate` with back/forward direction handling and `prefers-reduced-motion` support.
- **Build-time PDF script** — `predev`/`prebuild` run `tsx scripts.ts generate-resume` to output the gitignored `static/resume.pdf` using `pdf-lib`.
- **Paused AI endpoint** — `src/routes/api/chat/+server.ts` (Groq/OpenAI) is currently commented out; `/noritivity` remains as frontend UI only.

## dev & deploy

Environment is pinned with `nix/flake.nix` (loaded via `.envrc`), `pnpm`, and a `Justfile`.

```sh
pnpm install && pnpm dev
# or
just run
```

`vite.config.ts` selects `@sveltejs/adapter-vercel` by default or `@sveltejs/adapter-node` when `DEPLOY_TARGET=docker`. The multi-stage `node:22-alpine` `Dockerfile` runs as non-root `node` on `:3000` (`compose.yaml`), and `.github/workflows/docker.yml` publishes images to `ghcr.io` on `main` and `v*` tags.

```sh
docker compose up --build
# server hosted at localhost:3000
```

## license

[AGPL-3.0](./LICENSE)
