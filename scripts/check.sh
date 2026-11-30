#!/bin/sh
# Single check command for the repository. Mirrors .github/workflows/ci.yml.
# Fails on the first failing step. Usage: bash scripts/check.sh
set -e

echo ">> lint"
bun run lint

echo ">> typecheck"
bun run typecheck

echo ">> build"
bun run build

echo ">> tests (js)"
bun run test

echo ">> tests (go: apps/relay)"
cd apps/relay
test -z "$(gofmt -l .)" || { gofmt -l .; exit 1; }
go vet ./...
go test -race ./...

echo ">> tests (go: packages/cli)"
cd ../../packages/cli
test -z "$(gofmt -l .)" || { gofmt -l .; exit 1; }
go vet ./...
go test -race ./...

echo ">> all checks passed"