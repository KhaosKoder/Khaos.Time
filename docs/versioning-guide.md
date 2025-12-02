# Khaos.Time Versioning Guide

## Overview
- This solution follows [Semantic Versioning 2.0.0](https://semver.org/).
- Git tags are the single source of truth for every released version.
- We use [MinVer](https://github.com/adamralph/minver) (configured in `Directory.Build.props`) to calculate `Version`, `PackageVersion`, `AssemblyVersion`, and `FileVersion` at build time.
- All NuGet-packable projects (currently the `Khaos.Time` library that produces the `KhaosCode.Time` package) share the *same* version for any given commit.

## Semantic Versioning Rules
| Segment | Meaning | Examples for this solution |
| --- | --- | --- |
| **MAJOR** (`X.0.0`) | Introduces backwards-incompatible API or behavior changes. | Removing a public interface from `Khaos.Time`, changing constructor signatures, or altering clock semantics in a breaking way. |
| **MINOR** (`*.Y.0`) | Adds backwards-compatible functionality. | Introducing a new clock implementation, adding optional parameters, or providing additional extension helpers. |
| **PATCH** (`*.*.Z`) | Backwards-compatible bug fixes and maintenance. | Fixing incorrect timestamp math, improving documentation, or refactoring without API changes. |

Use this table when deciding the next version before tagging.

## Tagging and Releasing
1. Ensure the working tree is clean and all tests (including coverage) pass:
   ```powershell
   cd scripts
   .\test-with-coverage.ps1
   ```
2. Decide the new SemVer (`MAJOR.MINOR.PATCH`) based on the rules above.
3. Create and push a Git tag using the configured prefix `Khaos.Time/v`:
   ```powershell
   git tag Khaos.Time/v1.2.0
   git push origin Khaos.Time/v1.2.0
   ```
4. Build and pack from the repository root:
   ```powershell
   dotnet pack -c Release
   ```
5. Verify that every packable project produced a `.nupkg` in `src/Khaos.Time/bin/Release`, all sharing the tagged version (e.g., `KhaosCode.Time.1.2.0.nupkg`).
6. Publish the package(s) via `dotnet nuget push` or your CI pipeline as needed.

## Pre-release and Development Builds
- Commits after the last tag automatically receive prerelease versions such as `1.3.0-alpha.1`.
- The default prerelease label is `alpha`, as configured via `MinVerDefaultPreReleaseIdentifiers`.
- These builds are ideal for local validation, QA, or preview feeds; only push them intentionally.

## Do's and Don'ts
**Do**
- Change versions *only* by creating Git tags with the `Khaos.Time/v` prefix.
- Follow the SemVer rules when choosing MAJOR vs. MINOR vs. PATCH.
- Run the build, test, and coverage scripts before tagging to ensure a releasable state.

**Do Not**
- Manually edit `<Version>` or related properties in any `.csproj` file. MinVer owns them.
- Attempt to override MinVer by setting version properties locally—fix the tag instead.
- Publish packages whose versions are not backed by a Git tag (unless they are intentional prereleases).

If you accidentally tag the wrong version, delete or retag in Git (`git tag -d ...` / `git push --delete origin ...`) and rebuild rather than hacking project files.

## Cheat Sheet
- Breaking change (e.g., removing a public method): tag `Khaos.Time/v2.0.0`.
- New feature without breaking changes (e.g., add `HighPrecisionClock`): tag `Khaos.Time/v1.3.0`.
- Bug fix only (e.g., correct `VirtualSystemClock.Advance` math): tag `Khaos.Time/v1.2.1`.

## Relation to Other Libraries
This repository represents the standalone `KhaosCode.Time` product. Other repositories in the Khaos ecosystem manage their own version numbers and release cadence. Bundles or meta-packages should depend on the appropriate `Khaos.Time/vX.Y.Z` tags published here rather than sharing a global version.
