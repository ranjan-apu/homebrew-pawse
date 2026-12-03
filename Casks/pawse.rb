cask "pawse" do
  version "0.2.0"
  sha256 "1c11a98004ec6a660a2efc7c4eebc2df5b58606512a00c705b7389664b9b94b1"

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