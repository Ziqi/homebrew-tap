# Ziqi Official Homebrew Tap (`Ziqi/tap`)

[![Tap CI](https://github.com/Ziqi/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/Ziqi/homebrew-tap/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)

Official **Homebrew** (macOS & Linuxbrew) tap for zero-dependency computational forensics, deterministic verification, AI-sandbox policy, and financial time-series toolkits maintained by [`@Ziqi`](https://github.com/Ziqi). Every formula installs from bit-for-bit reproducible, Sigstore **SLSA Build Level 3** attested release archives.

## 30-Second Quickstart

```bash
brew tap Ziqi/tap

brew install Ziqi/tap/starhub-kit && starhub render --profile ai-sandbox --target tailscale-acl --dry-run
brew install Ziqi/tap/starshield-forensics && starshield demo
brew install Ziqi/tap/clearlens && clearlens demo
brew install Ziqi/tap/kline-kronos-suite && kline-kronos demo
brew install Ziqi/tap/diffquorum && diffquorum rogan-gladen --observed-passes 82 --total 100 --sensitivity 0.94 --specificity 0.92
```

## Formulas

| Formula | Deterministic Role | Upstream & Version | Provenance |
| :--- | :--- | :--- | :--- |
| **`starhub-kit`** | Declarative AI-sandbox & mesh firewall compiler targeting `nftables`, `macOS pf`, `Tailscale ACL`, `Sing-box` & `Mihomo` (`0 deps`, `starhub mcp`). | [`Ziqi/starhub-kit`](https://github.com/Ziqi/starhub-kit) (`v1.3.0`) | OpenSSF Silver `#16658` · SLSA L3 · Ed25519 `.sig` · `REUSE 3.3` |
| **`starshield-forensics`** | Read-only (`"rb"`) DFIR engine & 11-tool MCP: Velociraptor ZIP reconciliation, LevelDB WAL/SSTable tombstone carving, PDF `/ObjStm` diffs & `RFC 3161` sealing (`0 deps`). | [`Ziqi/starshield-forensics`](https://github.com/Ziqi/starshield-forensics) (`v0.6.0`) | OpenSSF Silver `#16602` · PyPI PEP 740 · SLSA L3 · Zenodo `10.5281/zenodo.24145804` |
| **`clearlens`** | Zero-backend BEC & wire-fraud triage workbench with deterministic outbound DLP, multi-currency FX stripping, and offline strict-CSP (`default-src 'none'`) web bundle (`0 deps`). | [`Ziqi/clearlens`](https://github.com/Ziqi/clearlens) (`v1.0.0`) | OpenSSF Silver `#16718` · SLSA L3 · `REUSE 3.3` |
| **`kline-kronos-suite`** | Point-in-time (`t <= T0`) financial OHLCV hygiene engine, look-ahead leakage auditor, multi-market right-closed `1m -> 5m` aggregator & JSONL window exporter (`0 deps`). | [`Ziqi/KLine-Kronos-Suite`](https://github.com/Ziqi/KLine-Kronos-Suite) (`v1.2.0`) | OpenSSF Silver `#16679` · SLSA L3 · Ed25519 `.sig` · `REUSE 3.3` |
| **`diffquorum`** (`starcouncil` alias) | Hash-blinded diff review (`SHA-256`), isolated holdout evaluation vaults & Rogan-Gladen statistical evaluator calibration (`0 deps`). | [`Ziqi/diffquorum`](https://github.com/Ziqi/diffquorum) (`v0.6.0`) | OpenSSF Silver `#16755` · SLSA L3 · `REUSE 3.3` |

## License

MIT License. See [`LICENSE`](./LICENSE).
