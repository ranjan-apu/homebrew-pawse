# homebrew-pawse

Homebrew tap for [Pawse](https://github.com/ranjan-apu/pawse), a native macOS
menu-bar break reminder.

```sh
brew install --cask --no-quarantine ranjan-apu/pawse/pawse
```

`Brewfile` form:

```ruby
tap "ranjan-apu/pawse"
cask "pawse", args: { no_quarantine: true }
```

The `--no-quarantine` flag matters: Pawse is not notarized, so without it macOS
puts the first launch behind a Gatekeeper prompt (System Settings → Privacy &
Security → Open Anyway).
