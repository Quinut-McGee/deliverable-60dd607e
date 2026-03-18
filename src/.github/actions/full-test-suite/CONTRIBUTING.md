# CONTRIBUTING.md

Thank you for your interest in contributing to the **NEAR Full Test Suite** GitHub Action! This guide will help you understand how to set up your development environment, run tests, and submit high-quality pull requests.

---

## 🛠️ Getting Started: Setting Up Your Development Environment

Before you begin contributing, ensure you have the following prerequisites installed:

### Prerequisites
- **Node.js** (v18 or higher recommended)
- **npm** (v9+)
- **GitHub CLI** (`gh`) – optional but helpful for creating PRs
- **Git** – version control system

### Step-by-Step Setup

1. **Fork the Repository**
   - Go to [https://github.com/near/near-full-test-suite](https://github.com/near/near-full-test-suite) and click **Fork** in the top-right corner.

2. **Clone Your Fork**
   ```bash
   git clone https://github.com/<your-username>/near-full-test-suite.git
   cd near-full-test-suite
   ```

3. **Install Dependencies**
   ```bash
   npm install
   ```

4. **Set Up GitHub Token (for Testing)**
   - You’ll need a personal access token to run tests that involve artifact uploads and CI checks.
   - Generate a token with `repo` scope at [https://github.com/settings/tokens](https://github.com/settings/tokens).
   - Store it as `GITHUB_TOKEN` in your local `.env` file:
     ```bash
     echo "GITHUB_TOKEN=your-personal-access-token" > .env
     ```

5. **Enable Local Action Testing**
   - Use `npm run build` to compile the action.
   - Use `npm run test` to run all unit and integration tests.
   - You can also test in a local example project using `npm run test:example`.

---

## 🧪 Running Tests

The project includes both **unit tests** and **integration tests** for the composite action components.

### 1. Run Unit Tests
```bash
npm run test:unit
```
This runs Jest-based tests for individual steps (e.g., `setup-near.yml`, `build-contracts.yml`).

### 2. Run Integration Tests
```bash
npm run test:integration
```
This simulates the full GitHub Action workflow in a sandbox using `@actions/github` and `@actions/core` mocks. It verifies that all steps run correctly in sequence.

### 3. Run All Tests (Recommended)
```bash
npm test
```
This runs both unit and integration tests and ensures the entire action works as expected.

### 4. Test Locally in Example Project
We provide a sample NEAR project under `test/example-project` to test the full action end-to-end.

```bash
cd test/example-project
npm install
```

Then, in `.github/workflows/test.yml`, update the action path to point to your local version:
```yaml
uses: ./../../.github/actions/full-test-suite
```

Run it locally with:
```bash
npx @actions/github
```

> 💡 Tip: Use `npx @actions/github` to simulate GitHub Actions execution.

### 5. Validate Action Metadata
Check that `action.yml` is valid:
```bash
npm run validate:action
```
This validates the schema, input types, and required fields.

---

## 📦 Making Changes: Extending or Modifying the Action

You can extend or modify the action in several ways:

### 1. Add a New Step (Composite Action)

If you want to add a new logical step (e.g., `run-coverage-analysis.yml`), follow these steps:

- Create a new file: `.github/actions/full-test-suite/steps/<step-name>.yml`
- Define the step with `runs: using: 'composite'`
- Use `inputs` to accept configuration values
- Use `env` and `shell: bash` for consistency
- Include `id` and `env` outputs for downstream steps

Example:
```yaml
# .github/actions/full-test-suite/steps/run-custom-lint.yml
name: 'Run Custom Linting Rules'
description: 'Run additional linting rules specific to project standards'

inputs:
  extra-rules:
    description: 'Path to custom ESLint rules file'
    required: false
    default: ''

runs:
  using: 'composite'
  steps:
    - name: Run extra linting
      run: |
        cd ${{ inputs.working-directory }}
        if [ -n "${{ inputs.extra-rules }}" ]; then
          npx eslint . --config ${{ inputs.extra-rules }}
        fi
      env:
        NODE_ENV: ${{ inputs.ci-mode && 'ci' || 'development' }}
```

Then, add it to the main `action.yml` under `steps`:
```yaml
- name: Run Custom Linting
  uses: ./.github/actions/full-test-suite/steps/run-custom-lint.yml
  with:
    extra-rules: ./custom-lint.config.js
    working-directory: ${{ inputs.working-directory }}
    ci-mode: ${{ inputs.ci-mode }}
```

### 2. Modify Existing Behavior

To change behavior (e.g., default coverage include pattern), update the relevant input and logic.

For example, to make `test-coverage-include` default to `"src/**,contracts/**"`:
```yaml
# In action.yml
test-coverage-include:
  description: 'Files or directories to include in coverage report'
  required: false
  default: 'src/**,contracts/**'
```

Ensure any changes to logic are tested in `test/integration/*`.

### 3. Update Documentation

Always update:
- `README.md` if the feature affects usage
- `CONTRIBUTING.md` if new patterns are introduced
- `action.yml` if inputs or behavior change

### 4. Add New Inputs

When adding new inputs, follow the schema:

- Use `enum` for limited choices
- Use `default` values
- Provide clear `description`

```yaml
inputs:
  custom-build-command:
    description: 'Custom command to run instead of default `npm run build`'
    required: false
    default: ''
```

Then use it in the appropriate step:
```yaml
run: |
  cd ${{ inputs.working-directory }}
  if [ -n "${{ inputs.custom-build-command }}" ]; then
    eval ${{ inputs.custom-build-command }}
  else
    npm run build
  fi
```

---

## 📝 Pull Request Guidelines

When you’re ready to submit a pull request (PR), follow these guidelines:

### ✅ Before Submitting

- [ ] All tests pass (`npm test`)
- [ ] Your changes are documented in `README.md` and `CONTRIBUTING.md`
- [ ] You’ve added new test cases where appropriate
- [ ] You’ve updated `action.yml` with correct input types and descriptions
- [ ] You’ve used consistent naming (e.g., `run-<feature>.yml`)
- [ ] You’ve followed the formatting style (2 spaces, no trailing whitespace)

### 📤 Submitting the PR

1. Push your changes to your fork:
   ```bash
   git add .
   git commit -m "feat: add custom build command input"
   git push origin feature/custom-build-command
   ```

2. Open a PR from your branch to `main` on the original repo.

3. Include a clear title and description:
   - **Title**: Concise summary (e.g., `feat: Add custom build command input`)
   - **Description**:
     - What problem does it solve?
     - How does it work?
     - Example usage
     - Screenshots (if UI changes)

4. Request reviews from maintainers or team members.

### 🔄 After Submission

- Be responsive to feedback.
- Rebase and force-push if needed.
- Address PR comments and update the PR accordingly.

---

## 📚 Additional Resources

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Creating Composite Actions](https://docs.github.com/en/actions/creating-actions/creating-a-composite-action)
- [Action Metadata Reference](https://docs.github.com/en/actions/creating-actions/metadata-syntax-for-github-actions)
- [NEAR Developer Docs](https://docs.near.org)

---

## 🤝 We Welcome Contributors!

Whether you're fixing a bug, improving documentation, or adding a new feature — your contribution helps make the NEAR ecosystem more robust and developer-friendly.

Let’s build better testing workflows together!

---

> 🔗 **Join the NEAR Foundation Community**  
> [discord.gg/near](https://discord.gg/near) | [github.com/near](https://github.com/near) | [docs.near.org](https://docs.near.org)

---

**Last Updated:** April 5, 2025  
**Maintained by:** NEAR Foundation Team
