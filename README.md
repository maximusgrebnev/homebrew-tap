# Homebrew Tap

Official Homebrew Cask tap for open-source RF & electromagnetic engineering workbenches (macOS Apple Silicon `arm64` and Intel `x86_64`).

## Available Casks

### EMFieldBench

Full-wave wire (`PWS-3.0`) & 3D surface (`RWG-3D`) electromagnetic and antenna MoM workbench with Apple Metal GPU acceleration, Rust native kernels, TDR, multi-port MIMO, and AI Copilot / MCP.

```bash
brew install --cask --no-quarantine maximusgrebnev/tap/emfieldbench
```

Installs both `/Applications/EMFieldBench.app` and the `emfieldbench` CLI on your `PATH`.

- **Upgrade:** `brew upgrade --cask --no-quarantine maximusgrebnev/tap/emfieldbench`
- **Uninstall:** `brew uninstall --cask emfieldbench`
- **Source & Releases:** https://github.com/maximusgrebnev/emfieldbench

---

### FilterBench

Open-source, self-verifying electronic filter synthesis & Analog/RF EDA workbench.

```bash
brew install --cask --no-quarantine maximusgrebnev/tap/filterbench
```

Installs both `/Applications/FilterBench.app` and the `filterbench` CLI on your `PATH`.

- **Upgrade:** `brew upgrade --cask --no-quarantine maximusgrebnev/tap/filterbench`
- **Uninstall:** `brew uninstall --cask filterbench`
- **Website:** https://filterbench.org/
- **Source & Releases:** https://github.com/maximusgrebnev/filterbench
