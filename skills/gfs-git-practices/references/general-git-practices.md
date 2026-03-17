# General GFS Git Practices

## Overview

New GFS repositories follow **trunk-based development (TBD)**. This is the agreed modern standard for projects with strong CI/CD pipelines, where automated testing and deployment provide the safety net that long-lived branches would otherwise offer.

> **Note:** Legacy repositories (e.g. `gfs-ldos-app-pet-stp`) use gitflow due to out-of-order delivery and limited CI/CD maturity. Those repos have their own reference files. The practices below apply to new works.

## Core Principles

- `main` is always in a releasable state.
- Developers integrate to `main` frequently — at least once per day.
- Short-lived feature branches (1-2 days max) are acceptable; long-lived branches are avoided.
- Feature flags are used to hide incomplete work rather than deferring integration.
- The CI pipeline is the quality gate — all merges to `main` must pass a full build and test run.

## Branch Naming Conventions

| Branch Type | Format | Example |
|---|---|---|
| Feature / task | `feature/<ticket-id>` | `feature/PROJ-42` |
| Bug fix | `fix/<ticket-id>` | `fix/PROJ-99` |
| Release (if needed) | `release/<version>` | `release/1.4.0` |

## Branching Structure

- **`main`**: The single trunk. All work integrates here. Must always be green.
- **Feature branches**: Short-lived branches off `main`, merged back via pull request once CI passes. Delete after merge.
- **Release branches**: Optional. Cut from `main` only when a specific release needs to be stabilised independently (e.g. hotfixes against an older version). Not required when deploying directly from `main`.

## Day-to-Day Workflow

1. Pull latest `main`.
2. Create a short-lived branch: `feature/<ticket-id>`.
3. Commit small, focused changes. Push frequently.
4. Open a pull request to `main` — CI must pass before merge.
5. Merge and delete the branch. Deploy from `main`.

## Handling Incomplete Features

Use feature flags (environment config, LaunchDarkly, or equivalent) to merge incomplete work to `main` safely. Do not keep a branch open until a feature is fully complete.

## Hotfix Process

1. Branch from `main` using `fix/<ticket-id>`.
2. Apply the fix and ensure CI passes.
3. Merge to `main` via pull request.
4. Deploy from `main` and tag the release if required.
