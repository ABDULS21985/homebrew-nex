# Homebrew Tap for NexEngine

Official Homebrew tap for **NexEngine** CLI (`nex`, `nexctl`, and Linux `nexd`) and **Nex Desktop** (native macOS Apple Virtualization.framework runtime).

> **Maturity Notice:** NexEngine Core is currently **Core (Beta)** (`v0.9.0-beta.4`, `89cbb8f`; Wave 4 QA 9.5 / 10.0 GO (9.53); `22/22` `beta`, `0` `experimental`). Nex Desktop is `v0.10.0-native.11` (Apple-notarized Universal `.dmg`, macOS 13 Ventura+). Formal GA subsystems: `0`. See the [Stability Matrix](https://docs.veyndnex.com/reference/stability-matrix/) for exact subsystem status.

## Quick Install

```bash
# Add the tap
brew tap ABDULS21985/nex

# Install the NexEngine CLI (macOS & Linux, arm64/amd64)
brew install nex

# Install Nex Desktop (macOS 13 Ventura+, Apple Silicon & Intel Universal)
brew install --cask nex-desktop
```

Or in one line without tapping separately:

```bash
brew install ABDULS21985/nex/nex
brew install --cask ABDULS21985/nex/nex-desktop
```

## Upgrade

```bash
brew update
brew upgrade nex
brew upgrade --cask nex-desktop
```

## Verify Checksums

All SHA-256 checksums are pinned directly from the immutable release manifest:

- Release manifest: <https://veyndnex.com/downloads/v0.9.0-beta.4/checksums.txt>
- Latest channel JSON: <https://veyndnex.com/downloads/latest/latest.json>

## Links & Community

- Download page: <https://docs.veyndnex.com/download/>
- Documentation: <https://docs.veyndnex.com/>
- Public Proof & Benchmarks: <https://github.com/ABDULS21985/nexengine>
- Discussions: <https://github.com/ABDULS21985/nexengine/discussions>
- Issues: <https://github.com/ABDULS21985/nexengine/issues>

## License

This Homebrew tap repository (formula/cask definitions and README) is licensed under the Apache License, Version 2.0 ([`LICENSE`](LICENSE)). The distributed NexEngine and Nex Desktop binaries remain proprietary software of Veynd Nex (`VEYNDI DIGITAL TECHNOLOGIES LTD`).
