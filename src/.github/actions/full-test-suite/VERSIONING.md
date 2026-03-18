# Semantic Versioning Strategy for NEAR Full Test Suite

This document outlines the semantic versioning (SemVer) strategy for the **NEAR Full Test Suite** GitHub Action. The goal is to ensure predictable, transparent, and consistent versioning that reflects the nature and impact of changes to the action.

---

## 📌 Overview

The NEAR Full Test Suite follows **Semantic Versioning 2.0.0** (`MAJOR.MINOR.PATCH`) as defined in [semver.org](https://semver.org/).

> **Version format:** `vMAJOR.MINOR.PATCH`

| Part       | Meaning |
|------------|--------|
| `MAJOR`    | Breaking changes to the action's public interface or behavior |
| `MINOR`    | Backward-compatible new features or enhancements |
| `PATCH`    | Backward-compatible bug fixes and minor improvements |

All versions are prefixed with `v` (e.g., `v1.2.3`).

---

## 🧩 Versioning Rules

### ✅ **PATCH (`vX.Y.Z`)** — *Minor Fixes and Hotfixes*
Increment the **PATCH** version when:
- Fixing bugs in existing functionality (e.g., incorrect test filtering, coverage reporting issues).
- Improving error messages or logging clarity.
- Fixing incorrect default values or incorrect handling of edge cases in inputs.
- Updating internal dependencies (e.g., `jest`, `nyc`, `eslint`, `codecov`) without changing behavior.
- Fixing incorrect file paths, caching logic, or environment setup.
- Improving stability, performance, or reliability of steps (without adding new features).

> 🔹 **Example:**  
> `v1.2.1` – Fixed a bug where `test-include-regex` was not properly applied during custom test runs.

---

### ✅ **MINOR (`vX.Y.Z`)** — *New Features and Enhancements*
Increment the **MINOR** version when:
- Adding new input parameters (e.g., `test-include-coverage`, `use-coverage-report`).
- Introducing new test types or validation steps (e.g., adding `test-type: "e2e"` in the future).
- Adding support for new NEAR CLI versions, Node.js versions, or package managers.
- Enhancing existing features (e.g., adding support for multiple coverage reporters, improved artifact organization).
- Improving documentation or example workflows.
- Adding new optional steps (e.g., `run-mock-validation` or `verify-contract-abi`).
- Upgrading dependencies that may change behavior but are backward-compatible (e.g., `jest@29` → `jest@29.5`).

> 🔹 **Example:**  
> `v1.3.0` – Added support for `test-type: "custom"` with `test-include-regex` and `test-include` for fine-grained test selection.

---

### ❌ **MAJOR (`vX.Y.Z`)** — *Breaking Changes*
Increment the **MAJOR** version when:
- Removing or renaming existing input parameters (e.g., renaming `testnet-credentials` to `deploy-credentials`).
- Changing the behavior of a step in a way that breaks existing workflows (e.g., changing `test-type=all` to skip `unit` tests by default).
- Changing the default value of a required input (e.g., `ci-mode: true` → `false` by default).
- Replacing or removing a step entirely (e.g., removing `run-lint` step and requiring external linting).
- Breaking backward compatibility in argument parsing (e.g., changing `build-args: "--release"` to `--release=true`).
- Requiring new required inputs that were previously optional (e.g., `github-token` becomes mandatory if `use-coverage-report` is enabled).
- Changing the structure of output artifacts or environment variables.
- Removing support for deprecated Node.js or NEAR CLI versions.

> 🔹 **Example:**  
> `v2.0.0` – Removed `testnet-credentials` input and replaced it with `deploy-credentials` and `deploy-network` for better separation of concerns.

---

## 🔍 Versioning Workflow

### 🔄 Version Bump Process
1. **Review PRs and changes** before merging.
2. Determine the impact of changes:
   - Does it break existing workflows? → **MAJOR**
   - Does it add new features or inputs? → **MINOR**
   - Is it a bug fix or small improvement? → **PATCH**
3. Update the version in `.github/actions/full-test-suite/action.yml`:
   ```yaml
   version: v1.3.0
   ```
4. Commit with a message like:
   ```bash
   chore(release): bump to v1.3.0
   ```
5. Create a Git tag:
   ```bash
   git tag -a v1.3.0 -m "Release v1.3.0: Add test-include-regex support"
   git push origin v1.3.0
   ```
6. The GitHub Action Marketplace automatically picks up tagged versions and publishes them.

---

## 📦 Publishing to Marketplace

- Only **tagged releases** (`vX.Y.Z`) are published to the GitHub Marketplace.
- Unreleased branches or PRs are **not** published.
- Each version is versioned independently and can be referenced in workflows via:
  ```yaml
  - uses: near/near-full-test-suite@v1.3.0
  ```
- Version aliases are supported:
  - `@latest` → latest stable version
  - `@v1` → latest `v1.x.x` release
  - `@v1.3` → latest `v1.3.x` release

> ✅ **Best Practice:** Always pin versions in production workflows (e.g., `@v1.3.0`) to avoid unexpected behavior.

---

## 🛠️ Example Version History

| Version   | Type   | Description |
|----------|--------|-----------|
| `v1.0.0` | Initial | First stable release with full test suite support (linting, unit, integration, coverage, deployment validation) |
| `v1.1.0` | MINOR  | Added `test-include-regex` and `test-include` inputs for custom test selection |
| `v1.2.0` | MINOR  | Added `use-coverage-report` and `codecov-token` inputs for Codecov integration |
| `v1.2.1` | PATCH  | Fixed issue where `test-include-coverage` was not respecting `test-coverage-exclude` |
| `v1.3.0` | MINOR  | Added `run-deploy-validation` step and `testnet-credentials` input for testnet deployment testing |
| `v1.3.1` | PATCH  | Fixed incorrect `NEAR_NETWORK` environment variable for `local` network |
| `v2.0.0` | MAJOR  | Breaking change: renamed `testnet-credentials` → `deploy-credentials`, changed `test-type` behavior |

---

## 📌 Summary

| Change Type | Version Increment | When to Use |
|-------------|-------------------|-------------|
| Bug Fixes | `PATCH` | Minor improvements, corrections, stability |
| New Features | `MINOR` | Added inputs, steps, or functionality |
| Breaking Changes | `MAJOR` | Renamed inputs, changed defaults, removed features |

> ✅ **Always test changes with a sample workflow before releasing.**  
> ✅ **Use semantic versioning consistently across all NEAR Foundation GitHub Actions.**

---

## 📎 References

- [Semantic Versioning 2.0.0](https://semver.org/)
- [GitHub Actions Versioning Guide](https://docs.github.com/en/actions/creating-actions/about-actions#versioning-your-action)
- [GitHub Marketplace Versioning](https://docs.github.com/en/actions/creating-actions/publishing-actions-in-github-marketplace)

---

**Maintained by:** NEAR Foundation  
**Last Updated:** 2025-04-05
