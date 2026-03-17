# Git Branch Cleanup & Sync

## Overview

Regular cleanup keeps your local repository tidy: stale local branches accumulate quickly and make it hard to see what is actively in flight. Run this routine after merges land on the remote, or at the start of a working session.

## Full Cleanup Sequence

```bash
# 1. Fetch all remote changes and prune remote-tracking refs for deleted branches
git fetch --all --prune

# 2. Switch to the main branch
git checkout main

# 3. Pull latest changes
git pull

# 4. Delete local branches whose remote counterpart has been merged and deleted
git branch -vv | grep ': gone]' | awk '{print $1}' | xargs -r git branch -d
```

> **Note:** `-d` (lowercase) performs a safe delete — git will refuse to delete a branch that has unmerged commits. Use `-D` only if you are certain you want to discard unmerged work.

## Step-by-Step Explanation

### 1. Fetch and prune

```bash
git fetch --all --prune
```

- `--all` fetches from all configured remotes (typically just `origin`).
- `--prune` removes remote-tracking refs (e.g. `origin/feature/PROJ-42`) for branches that no longer exist on the remote. Without this, `git branch -vv` keeps showing `[origin/feature/PROJ-42]` even after the remote branch is deleted.

### 2. Switch to main

```bash
git checkout main
```

Ensures you are not on a branch you are about to delete. Also required before pulling main.

### 3. Pull main

```bash
git pull
```

Brings your local `main` up to date with `origin/main`.

### 4. Delete merged local branches

```bash
git branch -vv | grep ': gone]' | awk '{print $1}' | xargs -r git branch -d
```

- `git branch -vv` lists local branches with their upstream tracking info.
- `grep ': gone]'` filters to branches whose upstream has been deleted on the remote.
- `awk '{print $1}'` extracts just the branch name.
- `xargs -r git branch -d` deletes each one safely (skips if there are unmerged commits).

## Checking What Will Be Deleted First

If you want to preview before deleting:

```bash
git branch -vv | grep ': gone]'
```

## gitflow Variant

On gitflow repos (e.g. `gfs-ldos-app-pet-stp`), substitute `main` for whichever long-lived branch you are syncing (`master` or `develop/BAU`):

```bash
git fetch --all --prune
git checkout develop/BAU
git pull
git branch -vv | grep ': gone]' | awk '{print $1}' | xargs -r git branch -d
```

Repeat for `master` if needed.
