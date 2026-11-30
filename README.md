# Homebrew tap for Burrow

[Burrow](https://github.com/esaiaswestberg/burrow) is a macOS menu bar app for SSH port tunnels.

```bash
brew install --cask esaiaswestberg/burrow/burrow
```

Burrow updates itself (through Sparkle), so `brew upgrade` skips it unless you pass `--greedy`.

The cask in `Casks/burrow.rb` is updated automatically by Burrow's release workflow; please don't edit it by hand.
