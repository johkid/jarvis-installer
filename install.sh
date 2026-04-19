#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
# Jarvis Installer
# Entry point for `curl -sSL ... | bash` installations.
#
# Status: PLACEHOLDER — flow pending implementation.
# ─────────────────────────────────────────────────────────────
set -euo pipefail

VERSION="0.0.1"
SCRIPT_NAME="jarvis-installer"

# ─────────────────────────────────────────────────────────────
# Parse arguments
# ─────────────────────────────────────────────────────────────
TOKEN=""
while [ $# -gt 0 ]; do
    case "$1" in
        --token=*)   TOKEN="${1#*=}" ;;
        --token)     TOKEN="$2"; shift ;;
        --version)   echo "$SCRIPT_NAME v$VERSION"; exit 0 ;;
        --help|-h)   cat <<EOF
Jarvis Installer v$VERSION

Usage:
  curl -sSL https://raw.githubusercontent.com/johkid/jarvis-installer/main/install.sh \\
    | bash -s -- --token=<license_token>

Options:
  --token=<token>   License token obtained at johkid.com
  --version         Show installer version
  --help            Show this help

EOF
                     exit 0 ;;
        *)           echo "Unknown option: $1" >&2; exit 1 ;;
    esac
    shift
done

# ─────────────────────────────────────────────────────────────
# Guard: require token
# ─────────────────────────────────────────────────────────────
if [ -z "$TOKEN" ]; then
    cat <<EOF >&2

Jarvis Installer v$VERSION

ERROR: license token is required.

To install Jarvis:
  1. Purchase at https://johkid.com
  2. Copy the license token from your confirmation email
  3. Run:
     curl -sSL https://raw.githubusercontent.com/johkid/jarvis-installer/main/install.sh \\
       | bash -s -- --token=<your_token>

EOF
    exit 2
fi

# ─────────────────────────────────────────────────────────────
# Installation flow (to be implemented)
# ─────────────────────────────────────────────────────────────
cat <<EOF

Jarvis Installer v$VERSION
─────────────────────────────────────────
Status: PLACEHOLDER — flow not yet implemented.

Planned steps:
  1. Verify token signature
  2. Decode entitlements (core + allowed modules)
  3. Backup existing ~/.claude/ if present
  4. Sparse-checkout johkid/jarvis-market using token
  5. Run core's install.sh
  6. Run each module's install.sh
  7. Write ~/.claude/installed_modules.json
  8. Run jarvis doctor

For pre-release access or support:
  ansjoh0217@gmail.com
  https://johkid.com

EOF
exit 0
