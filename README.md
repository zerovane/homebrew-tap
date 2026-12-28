# zerovane/homebrew-tap

Official Homebrew Tap for [gemini-gravity](https://github.com/zerovane/gemini-gravity) — zero-dependency native Go host-bridge, persistent PTY pool, and local/remote MCP Hub for Gemini on macOS.

## Install

```bash
brew tap zerovane/tap && (brew trust zerovane/tap 2>/dev/null || true)
brew install zerovane/tap/gemini-gravity && brew services start gemini-gravity
```

## Upgrade

```bash
brew update
brew upgrade gemini-gravity
brew services restart gemini-gravity
```

## License

MIT
