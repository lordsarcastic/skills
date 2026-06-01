# Skills

This repository contains Codex skills that document how I prefer to build applications. Each skill is a folder with a `SKILL.md` file and optional `agents/openai.yaml` metadata.

## Available Skills

| Skill | Use it for |
| --- | --- |
| `build-my-apps` | General app-building defaults across stacks: Rust backends, Angular frontends, Tailwind styling, Docker, Temporal, PostgreSQL, releases, CI, docs, event logging, testing, and operational conventions. |
| `build-rust-apps` | Rust backend apps: routes/services/libs/models structure, Axum-style APIs, Toasty CLI migrations, DTO boundaries, request event logs, observability, and Docker-backed tests. |
| `build-typescript-apps` | Standalone Fastify TypeScript apps: Bun by default, strict TypeScript, Biome, route/service/lib/model boundaries, validation, OpenAPI, and typed errors. |
| `build-python-apps` | Python services: `uv`, Ruff, Pyright, pytest, typed code, `src` layout, service-layer business logic, and configuration defaults. |
| `build-django-apps` | Django/DRF services: Pydantic settings, PostgreSQL, `dj_database_url`, no viewsets, service-oriented APIs, WhiteNoise, Cloudflare R2, Docker, and typed Python. |
| `build-microservices` | Microservice architecture: service manifests, permission contracts, service registration, generated clients, frontend manifests, auth boundaries, and service documentation. |

## How To Use

Reference a skill explicitly in a Codex prompt with `$skill-name`.

Examples:

```text
Use $build-my-apps to scaffold this product.
Use $build-rust-apps while refactoring this backend.
Use $build-django-apps to design this DRF service.
Use $build-microservices to add service-to-service auth and manifests.
```

Codex can also invoke skills implicitly when their descriptions match the task, but explicit references are useful when you want a particular convention applied.

## Repository Layout

```text
build-my-apps/
  SKILL.md
  agents/openai.yaml
build-rust-apps/
  SKILL.md
  agents/openai.yaml
...
```

`SKILL.md` is the source of truth for a skill. `agents/openai.yaml` contains UI metadata such as display name, short description, and default prompt.

## Installing Locally

To make these skills available to Codex from this repository, run the installer:

```bash
./scripts/install-skills.sh
```

The script prompts for the install location and defaults to `${CODEX_HOME:-$HOME/.codex}/skills`.

If you are working directly from this repo in a Codex session, you can also point Codex at the skill path explicitly in the prompt.

## Maintaining Skills

When editing or adding a skill:

1. Keep the folder name and `name` frontmatter identical.
2. Keep frontmatter limited to `name` and `description`.
3. Put core guidance in `SKILL.md`; add references or scripts only when they are genuinely needed.
4. Keep `agents/openai.yaml` aligned with the skill.
5. Validate the skill after changes.

Validation:

```bash
python3 /Users/lordsarcastic/.codex/skills/.system/skill-creator/scripts/quick_validate.py ./build-my-apps
```

If your local Python does not have `PyYAML`, run validation from a temporary environment or another Python environment with `PyYAML` installed.
