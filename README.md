# homebrew-tap
Homebrew formulae for OpenCode Swarm on Apple Silicon.

```sh
brew tap anomalyco/tap
brew install ozairp/tap/opencode-swarm
opencode-swarm install
```

Keep `~/.local/bin` ahead of Homebrew in `PATH`. Start `opencode` and select Swarm with Shift+Tab. Use `opencode-swarm` or `ocm` directly for the enhanced launcher. Stock CLI subcommands pass through to the official OpenCode V2 formula. The native renderer requires a matching service version.

Use `brew upgrade` for updates. Run `opencode-swarm uninstall` before `brew uninstall opencode-swarm` to restore the previous user registration and remove the shims. If the installer reports an existing `opencode` executable, preserve it outside `~/.local/bin` before opting in.
