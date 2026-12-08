# macOS Homebrew Troubleshooting Guide

Common fixes for Homebrew issues on macOS Sequoia and Sonoma.

## Quick Start

Visit the full troubleshooting guide: **https://mx004.github.io/macos-brew-guide/**

The guide covers step-by-step fixes for the most common Homebrew problems on Apple Silicon and Intel Macs after macOS updates.

## Topics Covered

- **Permission denied** on `/opt/homebrew` after macOS upgrade
- **PATH not set** correctly on Apple Silicon (`/opt/homebrew` vs `/usr/local`)
- **Formula conflicts** after major macOS updates
- **Xcode Command Line Tools** missing or broken
- **Rosetta 2** compatibility for older formulae

## Verification

Run the doc verification script to ensure all sections and commands are present:

```bash
./scripts/verify-docs.sh
```

## Contributing

If you find an issue with the guide, open a PR against `index.html`.
