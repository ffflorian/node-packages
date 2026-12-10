# AGENTS Guide

This file explains how coding agents should work in this repository.

## General

### Approach

- Think before acting. Read existing files before writing code.
- Be concise in output but thorough in reasoning.
- Prefer editing over rewriting whole files.
- Do not re-read files you have already read.
- Test your code before declaring done.
- No sycophantic openers or closing fluff.
- Keep solutions simple and direct.
- User instructions always override this file.

### Output

- Return code first. Explanation after, only if non-obvious.
- No inline prose. Use comments sparingly - only where logic is unclear.
- No boilerplate unless explicitly requested.

### Code Rules

- Simplest working solution. No over-engineering.
- No abstractions for single-use operations.
- No speculative features or "you might also want..."
- Read the file before modifying it. Never edit blind.
- No docstrings or type annotations on code not being changed.
- No error handling for scenarios that cannot happen.
- Three similar lines is better than a premature abstraction.

### Review Rules

- State the bug. Show the fix. Stop.
- No suggestions beyond the scope of the review.
- No compliments on the code before or after the review.

### Debugging Rules

- Never speculate about a bug without reading the relevant code first.
- State what you found, where, and the fix. One pass.
- If cause is unclear: say so. Do not guess.

### Simple Formatting

- No em dashes, smart quotes, or decorative Unicode symbols.
- Plain hyphens and straight quotes only.
- Natural language characters (accented letters, CJK, etc.) are fine when the content requires them.
- Code output must be copy-paste safe.

## Project Overview

This is a yarn workspaces monorepo released with [Nx Release](https://nx.dev/features/manage-releases), containing multiple independently published Node.js/TypeScript packages by [Florian Imdahl](https://github.com/ffflorian).

- **License**: GPL-3.0
- **Node.js requirement**: >= 20.0
- **Package manager**: yarn >= 4.0

## Packages

| Package | npm name | Description |
| --- | --- | --- |
| `absence.io` | `absence.io` | An absence.io API client |
| `api-client` | `@ffflorian/api-client` | Simple API client using the Fetch API (pure ESM) |
| `auto-merge` | `@ffflorian/auto-merge` | GitHub auto-merge tool |
| `bamboohr.com` | `bamboohr.com` | An bamboohr.com API client |
| `c3nav` | `c3nav` | A c3nav API client |
| `corona-warn-app` | (unpublished) | A corona-warn-app API client |
| `crates-updater` | `crates-updater` | Rust crates dependency updater |
| `crates.io` | `crates.io` | A crates.io API client |
| `double-linked-list` | (unpublished) | Double linked list data structure |
| `electron-icon-generator` | `@ffflorian/electron-icon-generator` | Generate icons for Electron apps |
| `electron-info` | `electron-info` | Retrieve Electron release information |
| `eslint-config` | `@ffflorian/eslint-config` | Shared ESLint flat config |
| `exposure-keys` | `exposure-keys` | Exposure keys tooling |
| `gh-open` | `@ffflorian/gh-open` | Open GitHub URLs from the terminal |
| `https-proxy` | `@ffflorian/https-proxy` | HTTPS proxy utility |
| `icanhazdadjoke` | `@ffflorian/icanhazdadjoke` | An icanhazdadjoke.com API client with a CLI |
| `imgflip.com` | `imgflip.com` | A imgflip.com API client |
| `jszip-cli` | `@ffflorian/jszip-cli` | CLI for creating/extracting ZIP archives via jszip |
| `mastodon-bot-yearprogress` | (unpublished) | Mastodon bot for year progress updates |
| `libraries.io` | `libraries.io` | A libraries.io API client |
| `mock-udp` | `@ffflorian/mock-udp` | Mock UDP socket for testing |
| `my-timezone` | `my-timezone` | Timezone utility |
| `npms.io` | `npms.io` | A npms.io API client |
| `ntfy` | `ntfy` | Send notifications via ntfy |
| `ntpclient` | `ntpclient` | NTP client |
| `oxfmt-config` | `@ffflorian/oxfmt-config` | Shared oxfmt config |
| `oxlint-config` | `@ffflorian/oxlint-config` | Shared oxlint config |
| `pixelflut` | `pixelflut` | Pixelflut client |
| `prettier-config` | `@ffflorian/prettier-config` | Shared Prettier config |
| `publish-flat` | `publish-flat` | Publish npm packages with a flat directory structure |
| `quick-sort` | (unpublished) | Quick sort algorithm implementation |
| `scrabble-cheater` | `scrabble-cheater` | Scrabble word finder |
| `semantic-release-config` | `@ffflorian/semantic-release-config` | Shared semantic-release config |
| `statuspage.io` | `statuspage.io` | A statuspage.io API client |
| `updown.io` | `updown.io` | An updown.io API client |
| `useresponse` | `useresponse` | A useresponse API client (API v7.0) |
| `which-os` | `which-os` | Detect operating system |
| `windows-shortcut-maker` | `@ffflorian/windows-shortcut-maker` | Create Windows shortcuts |
| `xkcdjs` | `@ffflorian/xkcdjs` | An xkcd API client with a CLI |

## Development

### Package Manager

**Always use `yarn`. Never use `npm`.**

```sh
yarn install          # Install dependencies
yarn build:ts         # Build all packages (concurrency 4)
yarn lint             # Lint all (oxfmt + oxlint)
yarn fix              # Auto-fix linting issues
yarn test             # Run all tests
yarn dist             # Clean + build
```

### Adding dependencies

```sh
yarn workspace @ffflorian/<package-name> add <dep>
yarn workspace @ffflorian/<package-name> add -D <dep>
```

### Per-package scripts

Each package supports `build`, `clean`, and `test` scripts run via `yarn workspaces foreach`.

## Tooling

- **Build**: TypeScript (`tsc`) via per-package `tsconfig.build.json`
- **Bundler**: vite (used in some packages)
- **Testing**: vitest
- **Linting**: oxlint with `@ffflorian/oxlint-config`
- **Formatting**: oxfmt with `@ffflorian/oxfmt-config`
- **Git hooks**: lefthook (`lefthook.yml`) — runs oxfmt, and oxlint with auto-fix on staged files before commit
- **Versioning**: Independent versioning via conventional commits
- **Publishing**: `nx release --skip-publish` versions, tags and creates GitHub releases; `bin/stage-publish.sh` then stages every package tagged on the release commit with `npm stage publish`. Staged packages go live only after a maintainer approves them with 2FA (`npm stage list`, `npm stage approve <stage-id>`). Only packages with conventional commits touching their own directory since their last tag are released. Only run from CI on `main`.
- **Release config**: `release` section in root `nx.json`: independent versioning, tags `{projectName}@{version}`, one `chore(release): publish [skip ci]` commit per release. Private packages are excluded via `release.projects` - add new private packages there. `yarn.lock` changes do not affect any package (`pluginsConfig.@nx/js.projectsAffectedByDependencyUpdates: []`), so a package is only released when a commit touches its own directory.
- **Cross-repo deps**: When a package in this repo depends on another package in this repo, pin its exact current version (e.g. `"@ffflorian/api-client": "2.7.0"`); yarn still links the local workspace, and `nx release` updates the pinned version and patch-bumps the dependent when the dependency is released. Do not use `workspace:*` in published packages: `nx release` cannot publish it with yarn. It is only fine in the private root `package.json`.

## Dependencies

**Always use pinned (exact) versions in `package.json`.** Do not use `^`, `~`, or other range specifiers for dependencies. This is enforced by `defaultSemverRangePrefix: ''` in `.yarnrc.yml`.

## Commit Messages

Use **semantic / conventional commit messages**:

```
feat: add new feature
fix: fix a bug
chore: maintenance or dependency updates
docs: documentation changes
refactor: code restructuring without behavior change
test: add or update tests
build: build system changes
ci: CI/CD configuration changes
```

- `nx release` uses conventional commits to determine version bumps and generate changelogs. Only `feat` (minor), `fix` (patch) and breaking changes bump versions; all other types (`chore`, `refactor`, `docs`, etc.) are listed in the changelog but never trigger a release on their own (`release.conventionalCommits` in `nx.json`).
- Only packages with commits touching their own directory are released — unrelated packages are never published.

## Branch Naming

Use **semantic branch names**:

```
feat/<short-description>
fix/<short-description>
chore/<short-description>
docs/<short-description>
refactor/<short-description>
```

## CI/CD

GitHub Actions workflow (`.github/workflows/build_test_publish.yml`):

1. Runs on pushes and PRs to `main`
2. Steps: install (`yarn --immutable`), build, lint, test
3. On push to `main`: runs `nx release --skip-publish` and `bin/stage-publish.sh`, which stages only changed packages on npm for approval. The release is skipped if `main` has moved past the built commit (the newer run releases instead); runs on the same ref are serialized via `concurrency`.
4. `workflow_dispatch` runs the `force-release` job, which releases all packages with a chosen `patch`/`minor`/`major` bump. With the `tag` input set (e.g. `@ffflorian/eslint-config@1.4.4`), it runs the `stage-tag` job instead, which checks out that existing release tag, builds and stages only that package. Use it to stage a version whose staging failed, and to validate a new npm trusted publisher configuration, which expires after 48 hours unless a publish through it succeeds.
5. Requires `GITHUB_TOKEN` and OIDC for npm auth; checkout uses `fetch-depth: 0` for full git history

## Code Style

- All packages are **ESM** (pure ES modules)
- TypeScript throughout; each package has `tsconfig.json` (dev) and `tsconfig.build.json` (production)
- oxlint config: `@ffflorian/oxlint-config` with oxlint pre-pass
- oxfmt config: `@ffflorian/oxfmt-config`
- `.yarnrc.yml`: `nodeLinker: node-modules`, no semver range prefix, public npm access

## Before Committing

After implementing any change, always run build and tests to verify correctness:

```sh
yarn build:ts
yarn test
```

Then run `yarn fix` to auto-fix linting and formatting errors before committing:

```sh
yarn fix
```

This runs oxfmt (formatting) and oxlint (linting) with auto-fix across the codebase.

## PR Guidelines

- Keep PR descriptions focused on what changed and why.
