# Pet STP Branching Strategy

## Overview

The gfs-ldos-app-pet-stp repository follows gitflow but with some unique deviations, particularly around the development and release branches.

## Branching Structure

- **Master Branch**: The `master` branch is the stable production branch.
- **Development Branch**: The `develop/BAU` branch is used for ongoing development and integration.  Note importantly the `develop/BAU` branch contains both business as usual (BAU) work and feature development, which is a deviation from the standard gitflow approach where `develop` is typically reserved for integration of completed features.  As such some commits on `develop/BAU` are not ready for release.
- **Feature Branches**: Feature branches are created from `develop/BAU` and named using the format `feature/LDOS-1234`.
- **Release Branches**: Release branches are created from `develop/BAU` and named using the format `releases/<yyyy-mm-dd>`.  The release branch should be created from the latest commit on `develop/BAU` that has passed all tests and is ready for release.  If this is not possible then the release branch should be created from the latest commit on `develop/BAU` that has already been released.  Then individual commits from `develop/BAU` can be cherry picked into the release branch until the release branch contains all the commits that are ready for release.  Once the release branch is ready it is merged into `master` and tagged with the release version, and also merged back into `develop/BAU` to ensure any hotfixes or changes made during the release process are included in ongoing development.
- **Hotfix Branches**: Hotfix branches are created from `master` and named using the format `hotfix/LDOS-1234`.  Once the hotfix is complete it is merged back into both `master` and `develop/BAU`.
