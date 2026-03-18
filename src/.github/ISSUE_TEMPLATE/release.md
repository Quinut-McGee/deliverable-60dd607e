---
name: 🚀 Release
about: Create a new release for the NEAR Full Test Suite GitHub Action
title: 'v$VERSION - Release Notes'
labels: release
assignees: ''
---

# 🚀 NEAR Full Test Suite GitHub Action Release

## 📦 Version
`$VERSION`

> Replace this with the actual version number (e.g., `v1.3.0`)

---

## 📝 Changelog

Please provide a detailed changelog for this release. Include the following categories:

### ✅ Features
- [ ] Add new functionality (e.g., support for new test types, network options, or inputs)
- [ ] Introduce new configuration options or enhancements

### 🐛 Bug Fixes
- [ ] Resolve critical or high-priority issues
- [ ] Improve stability, performance, or reliability

### 🛠️ Improvements
- [ ] Enhance existing features (e.g., better error messages, improved caching)
- [ ] Refactor code for maintainability or readability

### 📚 Documentation
- [ ] Update README, action.yml, or usage examples
- [ ] Add or improve release notes and migration guides

### 🔧 Internal
- [ ] Dependency updates (e.g., `@actions/core`, `jest`, `nyc`)
- [ ] CI/CD pipeline improvements or workflow updates
- [ ] Tooling upgrades (e.g., `prettier`, `eslint`, `codecov`)

> **Example:**
> - ✅ Features: Added `test-include-regex` input to allow regex pattern matching for test files.
> - 🐛 Bug Fixes: Fixed issue where coverage reports were not generated when `test-type=custom`.
> - 🛠️ Improvements: Optimized dependency caching logic for faster CI runs.

---

## 📄 Release Notes

Provide a concise summary of the release for users. This should be suitable for inclusion in the GitHub release description and marketplace.

Include:
- What’s new in this version?
- Any breaking changes or migration steps?
- How can users upgrade or benefit from this release?

> **Example:**
> This release introduces support for regex-based test filtering via the new `test-include-regex` input, allowing more flexible test selection. It also includes performance improvements to dependency caching and better error handling during contract deployment validation. No breaking changes were introduced. Users upgrading from v1.2.0 should ensure their `testnet-credentials` are properly formatted in JSON.

---

## 🔗 Related Issues & Pull Requests

Link any relevant issues or PRs closed or merged in this release:

- Fixes #123: Resolve coverage collection failure on custom test runs
- Closes #145: Add support for `test-include-regex` input
- PR #150: Optimize cache key strategy for larger projects

---

## 🧪 Testing & Validation

Confirm that the following steps were performed before release:

- [ ] All unit and integration tests passed on CI
- [ ] Test suite runs successfully with multiple `node-version` and `network` configurations
- [ ] Coverage report is generated and uploaded (if enabled)
- [ ] Action was tested in a real repository (e.g., `near-examples/contract`)
- [ ] Release draft was reviewed by at least one team member

---

## 📦 Publish to GitHub Marketplace

- [ ] Action was published to the GitHub Marketplace
- [ ] Version tag was created: `v$VERSION`
- [ ] Release was published on GitHub (with changelog and release notes)
- [ ] Version was added to `action.yml` and `package.json` (if applicable)

---

## 📣 Communication

Please notify the NEAR community via:
- [ ] [NEAR Discord #dev-tools channel](https://discord.gg/near)
- [ ] [NEAR Twitter](https://twitter.com/nearprotocol)
- [ ] NEAR Foundation blog (if major update)

> **Example tweet:**
> 🚀 Just released v1.3.0 of the NEAR Full Test Suite! 🛠️ Now supports regex test filtering, faster caching, and better coverage reporting. Check it out: https://github.com/near/near-full-test-suite/releases/tag/v1.3.0 #Near #GitHubActions
