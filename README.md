# homebrew-pawse

Homebrew tap for [Pawse](https://github.com/ranjan-apu/pawse), a native macOS
menu-bar break reminder.

```sh
brew tap ranjan-apu/pawse
brew trust --tap ranjan-apu/pawse   # Homebrew requires trusting third-party taps
brew install --cask --no-quarantine pawse
```

`Brewfile` form (trust cannot be expressed here, run `brew trust --tap
ranjan-apu/pawse` once beforehand):

```ruby
tap "ranjan-apu/pawse"
cask "pawse", args: { no_quarantine: true }
```

The `--no-quarantine` flag matters: Pawse is not notarized, so without it macOS
puts the first launch behind a Gatekeeper prompt (System Settings → Privacy &
Security → Open Anyway).

On first launch Pawse registers itself to start at login. Turn that off in
Settings, or under System Settings → General → Login Items.

## Updating the cask

`Casks/pawse.rb` is kept current by
[`.github/workflows/bump.yml`](.github/workflows/bump.yml): a daily job reads the
latest [Pawse release](https://github.com/ranjan-apu/pawse/releases/latest) and
rewrites `version`/`sha256` from the published `.dmg.sha256` when they differ,
using this repository's own `GITHUB_TOKEN`. No cross-repository token is needed.
Run it on demand from the Actions tab ("Bump cask" → Run workflow).
