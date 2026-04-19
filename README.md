# Jarvis Installer

> **PUBLIC** — Installation entry point for the Jarvis system.

This repository contains the public installation script for Jarvis. It is
intentionally public so that `curl -sSL` installation works for everyone.

**The script itself does not grant access to any source code.** The license
token obtained at purchase is the sole gate — without a valid token, nothing
can be downloaded from the private marketplace.

## Installation

```bash
curl -sSL https://raw.githubusercontent.com/johkid/jarvis-installer/main/install.sh \
  | bash -s -- --token=<your_license_token>
```

Purchase Jarvis and obtain a token at [johkid.com](https://johkid.com).

## What This Script Does

1. Parses and verifies the provided license token signature
2. Resolves which modules you've purchased (from token payload)
3. Backs up your existing `~/.claude/` if present
4. Sparse-checkouts `johkid/jarvis-market` (private) using the token
5. Runs each component's `install.sh`
6. Writes `~/.claude/installed_modules.json` with your entitlements
7. Runs `jarvis doctor` to verify the install

## Security Note

- The installer is **publicly visible** so you can audit exactly what will run
  on your machine before installing.
- The installer does **not** contain any proprietary Jarvis source code.
- All source code is gated behind license token verification against the
  private `jarvis-market` repository.

## Related Repositories

| Repo | Visibility | Role |
| ---- | ---------- | ---- |
| [jarvis-gold](https://github.com/johkid/jarvis-gold) | PRIVATE | Source of truth (Sungmin only) |
| [jarvis-market](https://github.com/johkid/jarvis-market) | PRIVATE | Distribution bundle (license required) |
| [jarvis-installer](https://github.com/johkid/jarvis-installer) | PUBLIC | Installer entry (this repo) |

## Status

- **2026-04-19** — Scaffold created. Installation flow pending implementation.

## License

The installer script is proprietary in spirit, but publicly visible for audit
purposes. See [LICENSE](./LICENSE).
