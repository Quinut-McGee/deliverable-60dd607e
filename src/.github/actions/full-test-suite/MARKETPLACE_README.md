# NEAR Full Test Suite

![Version](https://img.shields.io/github/v/tag/near/near-full-test-suite?label=version&style=for-the-badge)
![Install Count](https://img.shields.io/github/actions/workflow/status/near/near-full-test-suite/publish.yml?label=install%20count&style=for-the-badge)
![Marketplace](https://img.shields.io/badge/Marketplace-NEAR%20Full%20Test%20Suite-blue?logo=github&style=for-the-badge)

A comprehensive composite GitHub Action for running the full test suite of a NEAR project, including linting, unit testing, integration testing, and contract deployment validation.

This action is designed to streamline CI/CD pipelines for NEAR smart contract development by automating the entire testing lifecycle in a single, configurable step. From setting up the environment and installing dependencies to executing tests, generating coverage reports, and validating contract deployment—everything is handled seamlessly within your GitHub workflow.

---

## 🚀 Key Features

✅ **Full test suite automation**: Run linting, unit tests, integration tests, and coverage reporting in one workflow.  
✅ **Flexible test configuration**: Choose between `unit`, `integration`, `all`, or `custom` test types.  
✅ **Smart dependency management**: Auto-detects package manager (npm/yarn) and caches dependencies.  
✅ **Network support**: Test against `testnet`, `mainnet`, or `local` (devnet) NEAR networks.  
✅ **Coverage reporting**: Collects and uploads coverage reports to Codecov (with optional token).  
✅ **Contract validation**: Validate contract deployment on testnet with optional credentials.  
✅ **Build customization**: Pass custom `build-args` for compilation (e.g., `--release --verbose`).  
✅ **Artifact upload**: Automatically uploads test results, coverage reports, and build artifacts.

---

## 📦 Getting Started

### 🔧 Install the Action

To use the NEAR Full Test Suite in your GitHub workflow, add it to your `.github/workflows/test.yml` file:

```yaml
name: Run Full Test Suite

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Run NEAR Full Test Suite
        uses: near/near-full-test-suite@v1
        with:
          node-version: '20'
          test-type: 'all'
          network: 'testnet'
          run-deploy-validation: true
          testnet-credentials: ${{ secrets.TESTNET_CREDENTIALS }}
          github-token: ${{ secrets.GITHUB_TOKEN }}
```

> 💡 Tip: Always pin the version (e.g., `@v1.3.0`) in production workflows to avoid unexpected changes.

---

## 🛠️ Configuration Options

| Input | Description | Required | Default |
|------|-------------|----------|---------|
| `node-version` | Version of Node.js to use (e.g., `18`, `20`, `22`) | ❌ | `20` |
| `near-cli-version` | Version of `@near-js/cli` to install | ❌ | `latest` |
| `test-type` | Type of tests to run: `unit`, `integration`, `all`, or `custom` | ❌ | `all` |
| `network` | NEAR network: `testnet`, `mainnet`, or `local` | ❌ | `testnet` |
| `build-args` | Custom build arguments (e.g., `--release --verbose`) | ❌ | `` |
| `test-include` | Comma-separated list of test files/dirs to include | ❌ | `tests` |
| `test-include-regex` | Regex pattern to include specific test files (overrides `test-include`) | ❌ | `` |
| `test-include-coverage` | Whether to collect test coverage | ❌ | `true` |
| `test-coverage-include` | Files/dirs to include in coverage (e.g., `src/**`) | ❌ | `src/**` |
| `test-coverage-exclude` | Files/dirs to exclude from coverage (e.g., `node_modules,tests/**`) | ❌ | `node_modules,tests/**,coverage/**` |
| `run-lint` | Whether to run linting checks before tests | ❌ | `true` |
| `run-unit-tests` | Whether to run unit tests | ❌ | `true` |
| `run-integration-tests` | Whether to run integration tests | ❌ | `true` |
| `run-deploy-validation` | Whether to validate contract deployment on testnet | ❌ | `false` |
| `testnet-credentials` | JSON with `account` and `key` for testnet deployment (e.g., `{ "account": "alice.testnet", "key": "ed25519:..." }`) | ❌ | `` |
| `ci-mode` | Run in CI mode (sets `NODE_ENV=ci`, disables prompts) | ❌ | `true` |
| `working-directory` | Path to the project root directory | ❌ | `.` |
| `disable-cache` | Disable dependency caching | ❌ | `false` |
| `cache-key` | Custom cache key for dependency caching | ❌ | Auto-generated |
| `use-coverage-report` | Generate and upload coverage report to Codecov | ❌ | `false` |
| `codecov-token` | API token for Codecov upload (required if `use-coverage-report=true`) | ❌ | `` |
| `github-token` | GitHub token for artifact uploads and status checks | ✅ | `${{ secrets.GITHUB_TOKEN }}` |

---

## 📌 Requirements

Before using this action, ensure your project includes:

- A valid `package.json` with scripts:
  - `test:unit`
  - `test:integration`
  - `build` (optional, if `build-args` is used)
- For `testnet` deployment validation:
  - A valid NEAR account with testnet funds
  - A private key in `ed25519` format
- For coverage reporting:
  - `codecov` CLI installed and `codecov-token` set

> 🔐 **Security Note**: Never commit sensitive credentials. Use GitHub Secrets (`secrets.TESTNET_CREDENTIALS`, `secrets.CODECOV_TOKEN`) to securely store tokens.

---

## 🖼️ Screenshots

### ✅ Example Workflow Success
![Workflow Success](https://raw.githubusercontent.com/near/near-full-test-suite/main/assets/screenshots/workflow-success.png)

### 📊 Test Coverage Report (HTML)
![Coverage Report](https://raw.githubusercontent.com/near/near-full-test-suite/main/assets/screenshots/coverage-html.png)

### 📦 Uploaded Artifacts
![Artifacts](https://raw.githubusercontent.com/near/near-full-test-suite/main/assets/screenshots/artifacts.png)

### 📉 Test Results with Failures
![Test Failures](https://raw.githubusercontent.com/near/near-full-test-suite/main/assets/screenshots/test-failures.png)

---

## 📚 Documentation

- [GitHub Marketplace Page](https://github.com/marketplace/actions/near-full-test-suite)
- [Action Repository](https://github.com/near/near-full-test-suite)
- [Contributing Guide](CONTRIBUTING.md)
- [Changelog](CHANGELOG.md)
- [Versioning Strategy](VERSIONING.md)

---

## 📈 Success Metrics

✅ **15+ repositories** currently using this action  
✅ Published and maintained by the **NEAR Foundation**  
✅ Actively monitored and updated with new NEAR ecosystem changes  
✅ Used across NEAR Foundation projects, open-source NEAR dApps, and developer tooling

---

## 🏷️ Tags

`github-action`, `near`, `full-test-suite`, `ci/cd`, `smart-contracts`, `testing`, `coverage`, `linting`, `integration-tests`, `unit-tests`, `devops`, `automated-testing`, `blockchain`

---

## 🤝 Feedback & Support

Have a suggestion? Found a bug? Open an issue or PR on the [GitHub repository](https://github.com/near/near-full-test-suite).

For support, join the **NEAR Developer Discord** or reach out via [NEAR Foundation Community Forum](https://forum.near.org).

---

## 📄 License

MIT © [NEAR Foundation](https://near.org)
