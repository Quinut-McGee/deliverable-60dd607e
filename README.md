# GitHub Action - NEAR Full Test Suite

## Delivered Files

This archive contains 27 deliverable files.

### File Listing

```
.github/CODEOWNERS
.github/ISSUE_TEMPLATE/release.md
.github/actions/full-test-suite/ steps/setup-near.yml
.github/actions/full-test-suite/CONTRIBUTING.md
.github/actions/full-test-suite/MARKETPLACE_README.md
.github/actions/full-test-suite/README.md
.github/actions/full-test-suite/VERSIONING.md
.github/actions/full-test-suite/action.yml
.github/actions/full-test-suite/pack.sh
.github/actions/full-test-suite/steps/build-contracts.yml
.github/actions/full-test-suite/steps/generate-coverage.yml
.github/actions/full-test-suite/steps/init-project.yml
.github/actions/full-test-suite/steps/run-integration-tests.yml
.github/actions/full-test-suite/steps/run-linting.yml
.github/actions/full-test-suite/steps/run-unit-tests.yml
.github/actions/full-test-suite/steps/upload-artifacts.yml
.github/actions/test-repo/.gitkeep
.github/dependabot.yml
.github/workflows/example-full-test.yml
.github/workflows/lint-action.yml
.github/workflows/pr-check.yml
.github/workflows/publish.yml
.github/workflows/test-action.yml
.github/workflows/test-matrix.yml
.github/workflows/validate-publish.yml
CHANGELOG.md
LICENSE
```

## Task Summary

Completed: 30 / 30 tasks

- [completed] .github/actions/full-test-suite/action.yml: Initialize the composite action directory structure with necessary files
- [completed] .github/actions/full-test-suite/action.yml: Define input parameters for the composite action including test type, NEAR network, and build options
- [completed] .github/actions/full-test-suite/ steps/setup-near.yml: Create the first step of the composite action to set up the NEAR CLI and dependencies
- [completed] .github/actions/full-test-suite/steps/init-project.yml: Create the second step to initialize the project repository and install dependencies
- [completed] .github/actions/full-test-suite/steps/build-contracts.yml: Create the third step to build the NEAR smart contracts (if applicable)
- [completed] .github/actions/full-test-suite/steps/run-unit-tests.yml: Create the fourth step to run unit tests using Jest or similar framework
- [completed] .github/actions/full-test-suite/steps/run-integration-tests.yml: Create the fifth step to run integration tests against a local or testnet NEAR node
- [completed] .github/actions/full-test-suite/steps/run-linting.yml: Create the sixth step to run contract verification and linting checks
- [completed] .github/actions/full-test-suite/steps/generate-coverage.yml: Create the seventh step to generate test coverage reports
- [completed] .github/actions/full-test-suite/steps/upload-artifacts.yml: Create the eighth step to upload test artifacts and coverage reports to GitHub
- [completed] .github/actions/full-test-suite/README.md: Write a README.md for the composite action with usage instructions and input descriptions
- [completed] .github/workflows/test-action.yml: Create a test workflow file to validate the composite action locally
- [completed] .github/workflows/lint-action.yml: Add a GitHub Action to validate the action metadata and structure
- [completed] .github/workflows/example-full-test.yml: Create a minimal example workflow using the composite action in a sample NEAR project
- [completed] .github/workflows/test-matrix.yml: Generate a GitHub Actions matrix for testing across multiple Node.js versions
- [completed] .github/CODEOWNERS: Create a CODEOWNERS file to assign maintainers for the composite action
- [completed] LICENSE: Add a license file to the repository for the composite action
- [completed] CHANGELOG.md: Create a CHANGELOG.md to document version history and updates
- [completed] .github/dependabot.yml: Generate a .github/dependabot.yml file to manage dependency updates
- [completed] .github/workflows/publish.yml: Create a GitHub Action to publish the composite action to the Marketplace
- [completed] .github/actions/test-repo/.gitkeep: Set up a test repository to simulate real-world usage of the action
- [completed] .github/workflows/pr-check.yml: Create a GitHub Action workflow to simulate a pull request with the action
- [completed] .github/actions/full-test-suite/README.md: Add a badge for the action's status in README.md
- [completed] .github/actions/full-test-suite/README.md: Add a badge for the action's version and install count in README.md
- [completed] .github/actions/full-test-suite/pack.sh: Create a script to package the action for publishing
- [completed] .github/actions/full-test-suite/VERSIONING.md: Define a semantic versioning strategy for the action
- [completed] .github/ISSUE_TEMPLATE/release.md: Create a GitHub release template for new versions
- [completed] .github/actions/full-test-suite/CONTRIBUTING.md: Write a guide for contributors on how to extend or modify the action
- [completed] .github/workflows/validate-publish.yml: Create a CI/CD pipeline to validate the action before publishing
- [completed] .github/actions/full-test-suite/MARKETPLACE_README.md: Verify that the action is ready for Marketplace submission with all required metadata
