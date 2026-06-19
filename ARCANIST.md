# ARCANIST.md

## Stack

Excalidraw is a Yarn 1 monorepo with a single browser-facing app in `excalidraw-app/` plus shared packages in `packages/`. The sandbox runtime should boot the app through Docker using the repo `Dockerfile`, which builds the static app and serves it from nginx.

## Install

Use `bash .arcanist/setup.sh` for dependency setup. It runs `yarn install --frozen-lockfile --ignore-scripts --prefer-offline` once and exits early when the root workspace is already installed.

## Verify

Run the same commands CI uses for pull requests on code changes:

- `yarn test:other`
- `yarn test:code`
- `yarn test:typecheck`
- `yarn test:coverage --run`

For runtime proof, boot the authored stack with `docker compose -f .arcanist/docker-compose.yml up --build -d` and check `http://127.0.0.1:3360/`.

## Gotchas

- Do not read committed real env files such as `.env.development` or `.env.production`; treat them as opaque inputs.
- The app can boot without backend or auth credentials. Collaboration, share-link storage, AI, and Plus links depend on external services configured through `VITE_APP_*` variables, but the main editor still renders without them.
- The repo `docker-compose.yml` is not the Arcanist entrypoint. Use `.arcanist/docker-compose.yml` so Arcanist gets a stable port and a minimal boot chain.
- `yarn test:update` mutates snapshots and is not suitable for verify gates.

## Instruction Index

- `CLAUDE.md`: repo-wide structure, package/app split, and baseline development commands.
