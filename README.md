# AndThen Studio

Binaries of AndThen Studio, a local companion app for the [AndThen](https://github.com/IT-HUSET/andthen) plugin.

## Install

Pick one way per machine: each installs its own copy, and the one first on your `PATH` wins.

```bash
# macOS (Apple silicon) / Linux – Homebrew
brew install it-huset/andthen-studio/andthen-studio
```

```powershell
# Windows – Scoop
scoop bucket add andthen-studio https://github.com/IT-HUSET/homebrew-andthen-studio
scoop install andthen-studio
```

```bash
# macOS / Linux – install script
curl -fsSL https://github.com/IT-HUSET/homebrew-andthen-studio/releases/latest/download/install.sh | sh
```

```powershell
# Windows (PowerShell) – install script
irm https://github.com/IT-HUSET/homebrew-andthen-studio/releases/latest/download/install.ps1 | iex
```

Run `andthen-studio` from your project directory, or `andthen-studio --version` to check the installed version.
The installers also provide `andthen_studio` for existing scripts.

To update a Homebrew installation, run `brew update` and `brew upgrade andthen-studio`. For Scoop, run
`scoop update andthen-studio`. If you used an install script, rerun it.

## Uninstall

```bash
brew uninstall andthen-studio
```

```powershell
scoop uninstall andthen-studio
```

```bash
curl -fsSL https://github.com/IT-HUSET/homebrew-andthen-studio/releases/latest/download/uninstall.sh | sh
```

```powershell
irm https://github.com/IT-HUSET/homebrew-andthen-studio/releases/latest/download/uninstall.ps1 | iex
```

## License

[MIT](LICENSE). `andthen-studio --licenses` prints the notices of the third-party code the binaries embed.
