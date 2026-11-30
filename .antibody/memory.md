# Antibody memory

## Overview
- Repository francogalfre/coop.
- Written in go, javascript, shell, typescript.
- 166 harness files existed when Antibody first ran.

## Stack
- Language: go, javascript, shell, typescript.
- Tool: claude_code (coding_agent) and codex, github_actions (ci.yml), go_test, greptile, oxlint, typescript, vitest.
- Check command: bash scripts/check.sh runs lint, typecheck, build and all tests, mirroring ci.yml.

## Commands
- `dev` runs `bash scripts/dev.sh` (package.json script).
- `build` runs `turbo run build` (package.json script).
- `lint` runs `oxlint .` (package.json script).
- `typecheck` runs `turbo run typecheck` (package.json script).
- `test` runs `turbo run test` (package.json script).

## Conventions

## Decisions

## Rejected proposals

## Open questions
