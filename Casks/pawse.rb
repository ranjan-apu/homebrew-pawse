cask "pawse" do
  version "0.3.0"
  sha256 "4a46ba19c535643e059caaacca94804a2be0630f3bdef3e08a2f8a285129c599"

  url "https://github.com/ranjan-apu/pawse/releases/download/v#{version}/Pawse-#{version}.dmg"
  name "Pawse"
  desc "Native macOS menu-bar break reminder"
  homepage "https://github.com/ranjan-apu/pawse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Pawse.app"

  caveats <<~EOS
    Pawse is not notarized. If macOS refuses to open it, install with:
      brew install --cask --no-quarantine pawse

    On first launch Pawse starts at login. Turn that off in Settings, or under
    System Settings -> General -> Login Items.
  EOS
end