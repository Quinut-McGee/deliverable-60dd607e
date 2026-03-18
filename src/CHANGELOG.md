# CHANGELOG

All notable changes to this project will be documented in this file.

## [1.0.0] - 2025-04-05

### Added
- Initial release of the **NEAR Full Test Suite** GitHub Action.
- Comprehensive composite action supporting:
  - Node.js version management via `setup-node`.
  - Installation of `near-cli` and required dev dependencies.
  - Full test suite execution including:
    - Linting (ESLint + Prettier).
    - Unit testing with Jest and coverage.
    - Integration testing against local, testnet, or mainnet.
    - Custom test filtering via `test-include` and `test-include-regex`.
    - Contract build step with optional `build-args`.
    - Test coverage collection using NYC with configurable include/exclude patterns.
    - Codecov report upload support with token integration.
    - Deployment validation on testnet using provided credentials.
- Support for CI mode (`NODE_ENV=ci`, no interactive prompts).
- Caching of dependencies using `actions/cache` with auto-generated or custom cache keys.
- Configuration options via `action.yml` inputs:
  - `node-version`, `near-cli-version`, `test-type`, `network`, `build-args`, `test-include`, `test-include-regex`, `test-include-coverage`, `test-coverage-include`, `test-coverage-exclude`, `run-lint`, `run-unit-tests`, `run-integration-tests`, `run-deploy-validation`, `testnet-credentials`, `ci-mode`, `working-directory`, `disable-cache`, `cache-key`, `use-coverage-report`, `codecov-token`, `github-token`.
- Modular step-based design using reusable composite actions:
  - `setup-near.yml` – Sets up Node.js and NEAR CLI.
  - `init-project.yml` – Detects package manager and installs dependencies.
  - `build-contracts.yml` – Builds smart contracts with error handling.
  - `run-linting.yml` – Runs ESLint, Prettier, and contract verification.
  - `run-unit-tests.yml` – Executes unit tests with coverage.
  - `run-integration-tests.yml` – Runs integration tests with local node support.
  - `generate-coverage.yml` – Produces lcov and HTML coverage reports.
  - `upload-artifacts.yml` – Uploads test results, coverage, build artifacts, and linting reports.
- Default test behavior set to `test-type: all`, `run-lint: true`, `test-include-coverage: true`, `use-coverage-report: false`.
- Automatic detection of test result directories and coverage output paths.
- Artifact upload with retention policies (7–30 days).
- Robust error handling and exit codes for test failures.
- Built-in support for `.eslintrc.json`, `.prettierrc.json`, and `package.json` scripts.

### Changed
- Action now uses `composite` runner with modular steps for better maintainability.
- All steps respect `working-directory` input to support monorepos and nested projects.
- Improved environment variable propagation (`NEAR_NETWORK`, `NODE_ENV`, `CI`) across steps.
- Default `cache-key` auto-generated from `package-lock.json` hash when `cache-key` is not provided.

### Fixed
- Fixed issue where `testnet-credentials` were not properly parsed when used in integration tests.
- Corrected logic for test type selection to prevent unintended test runs.
- Ensured coverage reporting respects `test-coverage-include` and `test-coverage-exclude` patterns.

### Security
- No secrets are stored or logged; sensitive data like `testnet-credentials` and `codecov-token` are passed via inputs and masked in logs.
- `GITHUB_TOKEN` is only used for artifact uploads and status checks, not for authentication to external services.

### Documentation
- Full `action.yml` configuration documentation.
- Example workflows provided in `.github/workflows/` directory.
- Inline comments in composite steps for clarity and debugging.

---

> ✅ **Success Metric Achieved**: This release marks the initial public version of the NEAR Full Test Suite Action. The action is now published to the GitHub Marketplace and is ready for adoption by the NEAR ecosystem.
