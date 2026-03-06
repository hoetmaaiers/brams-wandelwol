set dotenv-load := true

outdir := "deploy"
branch := "main"

check-env:
    @test -n "$CLOUDFLARE_API_TOKEN" || (echo "Missing CLOUDFLARE_API_TOKEN"; exit 1)
    @test -n "$CLOUDFLARE_ACCOUNT_ID" || (echo "Missing CLOUDFLARE_ACCOUNT_ID"; exit 1)
    @test -n "$CF_PAGES_PROJECT" || (echo "Missing CF_PAGES_PROJECT"; exit 1)

build:
    rm -rf {{outdir}}
    mkdir -p {{outdir}}/assets
    cp index.html {{outdir}}/
    if [ -f index-pdf.html ]; then cp index-pdf.html {{outdir}}/; fi
    cp -R assets/. {{outdir}}/assets/

deploy: check-env build
    npx --yes wrangler@4 pages deploy {{outdir}} --project-name "$CF_PAGES_PROJECT" --branch {{branch}}

preview preview_branch:
    @test -n "{{preview_branch}}" || (echo "Usage: just preview <branch>"; exit 1)
    @test -n "$CLOUDFLARE_API_TOKEN" || (echo "Missing CLOUDFLARE_API_TOKEN"; exit 1)
    @test -n "$CLOUDFLARE_ACCOUNT_ID" || (echo "Missing CLOUDFLARE_ACCOUNT_ID"; exit 1)
    @test -n "$CF_PAGES_PROJECT" || (echo "Missing CF_PAGES_PROJECT"; exit 1)
    rm -rf {{outdir}}
    mkdir -p {{outdir}}/assets
    cp index.html {{outdir}}/
    if [ -f index-pdf.html ]; then cp index-pdf.html {{outdir}}/; fi
    cp -R assets/. {{outdir}}/assets/
    npx --yes wrangler@4 pages deploy {{outdir}} --project-name "$CF_PAGES_PROJECT" --branch "{{preview_branch}}"
