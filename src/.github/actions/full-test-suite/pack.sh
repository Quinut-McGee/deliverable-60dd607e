#!/bin/bash
# .github/actions/full-test-suite/pack.sh
# Script to package the NEAR Full Test Suite GitHub Action for publishing to the GitHub Marketplace.
# This script creates a bundle.zip file containing the entire action directory, ready for publishing.

set -euo pipefail

# === Configuration ===
ACTION_DIR=".github/actions/full-test-suite"
BUNDLE_NAME="bundle.zip"
BUNDLE_PATH="./${BUNDLE_NAME}"
ACTION_VERSION=$(grep -oE 'version:\s*[0-9]+\.[0-9]+\.[0-9]+' "${ACTION_DIR}/action.yml" | cut -d' ' -f2 | head -1)

# Validate that the action directory exists
if [ ! -d "${ACTION_DIR}" ]; then
  echo "❌ Error: Action directory '${ACTION_DIR}' does not exist." >&2
  exit 1
fi

# Validate that action.yml exists
if [ ! -f "${ACTION_DIR}/action.yml" ]; then
  echo "❌ Error: action.yml not found in '${ACTION_DIR}'." >&2
  exit 1
fi

# Validate that the version is properly defined
if [ -z "${ACTION_VERSION}" ]; then
  echo "❌ Error: Could not extract version from action.yml. Ensure 'version:' field is present." >&2
  exit 1
fi

# === Cleanup previous bundle ===
echo "🗑️  Removing existing bundle.zip if present..."
rm -f "${BUNDLE_PATH}"

# === Create the bundle ===
echo "📦 Creating bundle.zip for NEAR Full Test Suite v${ACTION_VERSION}..."

# Use zip to create the bundle, excluding .git and any unnecessary files
# Include only the core action files and necessary metadata
zip -r "${BUNDLE_PATH}" \
  "${ACTION_DIR}/action.yml" \
  "${ACTION_DIR}/README.md" \
  "${ACTION_DIR}/LICENSE" \
  "${ACTION_DIR}/steps/" \
  -x "*.git*" \
  -x "*.DS_Store" \
  -x "*/__pycache__/*" \
  -x "*/node_modules/*" \
  -x "*/coverage/*" \
  -x "*/test-results/*" \
  -x "*/reports/*" \
  -x "*/.nyc_output/*" \
  -x "*/.github/actions/full-test-suite/.git*" \
  -j  # Flatten directory structure (optional: keep hierarchy with -r)

# Check if zip succeeded
if [ $? -ne 0 ]; then
  echo "❌ Failed to create bundle.zip." >&2
  exit 1
fi

# === Verify bundle contents ===
echo "✅ Bundle created successfully: ${BUNDLE_PATH}"
echo "📦 Bundle contains:"
unzip -l "${BUNDLE_PATH}" | tail -n +4 | head -n 20

# Optional: Show size of the bundle
echo "📏 Bundle size: $(du -h "${BUNDLE_PATH}" | cut -f1)"

# === Final success message ===
echo
echo "🎉 Success! The NEAR Full Test Suite has been packaged as '${BUNDLE_NAME}'"
echo "📦 You can now publish this bundle to the GitHub Marketplace using:"
echo "   gh action publish ./$BUNDLE_NAME --token \${{ secrets.GITHUB_TOKEN }}"
echo
echo "📌 Note: The version in the bundle is v${ACTION_VERSION} as defined in action.yml."
echo "🔧 Ensure the GitHub Action name, description, and branding are consistent."
