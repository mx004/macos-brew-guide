#!/bin/bash
# Verify that onboarding documentation links are accessible and content is valid.
# Run this after updating any doc links in the guide.

set -e

echo "=== Onboarding Docs Verification ==="
echo ""

GUIDE_URL="https://mx004.github.io/macos-brew-guide/"

echo "Checking: $GUIDE_URL"
CONTENT=$(curl -sL "$GUIDE_URL")

# Verify page loads
if [ -z "$CONTENT" ]; then
    echo "FAIL: Page returned empty content"
    exit 1
fi
echo "  ✓ Page loads successfully"

# Verify key sections exist
for section in "Permission denied" "PATH Not Set" "Formula Conflicts" "Xcode Command Line" "Rosetta 2"; do
    if echo "$CONTENT" | grep -q "$section"; then
        echo "  ✓ Section found: $section"
    else
        echo "  ✗ Missing section: $section"
        exit 1
    fi
done

# Verify code blocks have correct commands
for cmd in "chown" "brew shellenv" "brew update" "xcode-select"; do
    if echo "$CONTENT" | grep -q "$cmd"; then
        echo "  ✓ Command documented: $cmd"
    else
        echo "  ✗ Missing command: $cmd"
    fi
done

echo ""
echo "=== All checks passed ==="
