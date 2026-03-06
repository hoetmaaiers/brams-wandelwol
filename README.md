# Brams Wonderwol Website

Static website for Brams Wonderwol, deployed on Cloudflare Pages.

## Project Structure

- `index.html`: Main mobile-first HTML page (includes light/dark/auto theme toggle).
- `index-pdf.html`: PDF-only fallback variant.
- `assets/`: Static assets (PDF, logo, and related files).
- `justfile`: Local build/deploy commands.

## Requirements

- `just`
- `node` + `npx`
- Cloudflare Pages project
- Cloudflare API token with Pages deploy permissions

## Environment Variables

Create a `.env` file (you can copy `.env.example`) with:

- `CLOUDFLARE_API_TOKEN`
- `CLOUDFLARE_ACCOUNT_ID`
- `CF_PAGES_PROJECT`

## Deploy From Local Machine

Production deploy:

```bash
just deploy
```

Preview deploy to a custom branch name:

```bash
just preview my-feature-branch
```

## What `just deploy` Does

1. Validates required environment variables.
2. Builds a `deploy/` folder with:
   - `index.html`
   - optional `index-pdf.html`
   - `assets/`
3. Runs:

```bash
npx --yes wrangler@4 pages deploy deploy --project-name "$CF_PAGES_PROJECT" --branch main
```

## Notes

- `deploy/` and `.env` are ignored via `.gitignore`.
- If Wrangler asks to create a new project, verify `CF_PAGES_PROJECT` exactly matches your existing Cloudflare Pages project name.
