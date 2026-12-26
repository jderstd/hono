set shell := ["bash", "-cu"]
set windows-shell := ["pwsh", "-Command"]

oxfmt := "pnpm exec oxfmt"
oxlint := "pnpm exec oxlint"
tsrs := "pnpm exec tsrs"
tsdown := "pnpm exec tsdown"
vitest := "pnpm exec vitest"
typedoc := "pnpm exec typedoc"
publish := "pnpm publish"

lsl_cfg := "-config ../../../.ls-lint.yaml"

hono := "./packages/hono"
sv := "./packages/hono-standard-validator"
zv := "./packages/hono-zod-validator"
openapi := "./packages/hono-openapi"

test_hono := "./tests/hono"
test_sv := "./tests/hono-standard-validator"
test_zv := "./tests/hono-zod-validator"
test_openapi := "./tests/hono-openapi"

exp_hono := "./examples/hono"
exp_sv := "./examples/hono-standard-validator"
exp_zv := "./examples/hono-zod-validator"
exp_openapi := "./examples/hono-openapi"

# Default action
_:
    just --list -u

# Install
i:
    pnpm install

# Lint code with ls-lint
lslint:
    cd ./{{hono}}/src && ls-lint {{lsl_cfg}}
    cd ./{{sv}}/src && ls-lint {{lsl_cfg}}
    cd ./{{zv}}/src && ls-lint {{lsl_cfg}}
    cd ./{{openapi}}/src && ls-lint {{lsl_cfg}}

    cd ./{{test_hono}}/src && ls-lint {{lsl_cfg}}
    cd ./{{test_sv}}/src && ls-lint {{lsl_cfg}}
    cd ./{{test_zv}}/src && ls-lint {{lsl_cfg}}
    cd ./{{test_openapi}}/src && ls-lint {{lsl_cfg}}

    cd ./{{exp_hono}}/src && ls-lint {{lsl_cfg}}
    cd ./{{exp_sv}}/src && ls-lint {{lsl_cfg}}
    cd ./{{exp_zv}}/src && ls-lint {{lsl_cfg}}
    cd ./{{exp_openapi}}/src && ls-lint {{lsl_cfg}}

# Lint code with typos-cli
typos:
    typos

# Type check code with tsrs
typecheck:
    {{tsrs}} -p ./{{hono}} --noEmit
    {{tsrs}} -p ./{{sv}} --noEmit
    {{tsrs}} -p ./{{zv}} --noEmit
    {{tsrs}} -p ./{{openapi}} --noEmit
    {{tsrs}} -p ./{{test_hono}} --noEmit
    {{tsrs}} -p ./{{test_sv}} --noEmit
    {{tsrs}} -p ./{{test_zv}} --noEmit
    {{tsrs}} -p ./{{test_openapi}} --noEmit
    {{tsrs}} -p ./{{exp_hono}} --noEmit
    {{tsrs}} -p ./{{exp_sv}} --noEmit
    {{tsrs}} -p ./{{exp_zv}} --noEmit
    {{tsrs}} -p ./{{exp_openapi}} --noEmit

# Lint code with Oxlint
lint:
    {{oxlint}} --fix --fix-suggestions --fix-dangerously

# Check code with Oxlint
lint-check:
    {{oxlint}}

# Format code
fmt:
    {{oxfmt}}

# Check formatting
fmt-check:
    {{oxfmt}} --check

# Build package
build:
    cd ./{{hono}} && {{tsdown}} -c tsdown.config.ts
    cd ./{{sv}} && {{tsdown}} -c tsdown.config.ts
    cd ./{{zv}} && {{tsdown}} -c tsdown.config.ts
    cd ./{{openapi}} && {{tsdown}} -c tsdown.config.ts

# Run tests
test:
    cd ./{{test_hono}} && {{vitest}} run
    cd ./{{test_sv}} && {{vitest}} run
    cd ./{{test_zv}} && {{vitest}} run
    cd ./{{test_openapi}} && {{vitest}} run

# Check code
check:
    just build
    just fmt-check
    just lslint
    just typos
    just typecheck
    just lint-check
    just test

# Generate APIs documentation
api:
    cd ./{{hono}} && {{typedoc}}
    cd ./{{sv}} && {{typedoc}}
    cd ./{{zv}} && {{typedoc}}
    cd ./{{openapi}} && {{typedoc}}

# Publish hono package with dev tag
publish-dev-hono:
    cd ./{{hono}} && {{publish}} --no-git-checks --tag dev

# Publish standard validator package with dev tag
publish-dev-sv:
    cd ./{{sv}} && {{publish}} --no-git-checks --tag dev

# Publish Zod validator package with dev tag
publish-dev-zv:
    cd ./{{zv}} && {{publish}} --no-git-checks --tag dev

# Publish OpenAPI package with dev tag
publish-dev-openapi:
    cd ./{{openapi}} && {{publish}} --no-git-checks --tag dev

# Publish all packages with dev tag
publish-dev:
    just publish-dev-hono
    just publish-dev-sv
    just publish-dev-zv
    just publish-dev-openapi

# Publish hono package as dry-run
publish-try-hono:
    cd ./{{hono}} && {{publish}} --no-git-checks --dry-run

# Publish standard validator package as dry-run
publish-try-sv:
    cd ./{{sv}} && {{publish}} --no-git-checks --dry-run

# Publish Zod validator package as dry-run
publish-try-zv:
    cd ./{{zv}} && {{publish}} --no-git-checks --dry-run

# Publish OpenAPI package as dry-run
publish-try-openapi:
    cd ./{{openapi}} && {{publish}} --no-git-checks --dry-run

# Publish all packages as dry-run
publish-try:
    just publish-try-hono
    just publish-try-sv
    just publish-try-zv
    just publish-try-openapi

# Publish hono package
publish-hono:
    cd ./{{hono}} && {{publish}}

# Publish standard validator package
publish-sv:
    cd ./{{sv}} && {{publish}}

# Publish Zod validator package
publish-zv:
    cd ./{{zv}} && {{publish}}

# Publish OpenAPI package
publish-openapi:
    cd ./{{openapi}} && {{publish}}

# Publish all packages
publish:
    just publish-hono
    just publish-sv
    just publish-zv
    just publish-openapi

# Clean builds (Linux)
clean-linux:
    rm -rf ./examples/*/dist

    rm -rf ./packages/*/dist

# Clean builds (macOS)
clean-macos:
    just clean-linux

# Clean builds (Windows)
clean-windows:
    Remove-Item -Recurse -Force ./examples/*/dist

    Remove-Item -Recurse -Force ./packaegs/*/dist

# Clean
clean:
    just clean-{{os()}}

# Clean everything (Linux)
clean-all-linux:
    just clean

    rm -rf ./examples/*/node_modules

    rm -rf ./tests/*/node_modules

    rm -rf ./packages/*/node_modules

    rm -rf ./node_modules

# Clean everything (macOS)
clean-all-macos:
    just clean-all-linux

# Clean everything (Windows)
clean-all-windows:
    just clean

    Remove-Item -Recurse -Force ./examples/*/node_modules

    Remove-Item -Recurse -Force ./tests/*/node_modules

    Remove-Item -Recurse -Force ./packages/*/node_modules

    Remove-Item -Recurse -Force ./node_modules

# Clean everything
clean-all:
    just clean-all-{{os()}}
