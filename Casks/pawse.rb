cask "pawse" do
  version "0.1.0"
  sha256 "ce22c9e2bd562a88567cfe9454947ebd7bc338a6ccaa9437cebd3ba84187bedf"

  url "https://github.com/ranjan-apu/pawse/releases/download/v#{version}/Pawse-#{version}.dmg"
  name "Pawse"
  desc "Native macOS menu-bar break reminder"
  homepage "https://github.com/ranjan-apu/pawse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Pawse.app"

  caveats <<~EOS
    Pawse is not notarized. If macOS refuses to open it, install with:
      brew install --cask --no-quarantine pawse

    On first launch Pawse starts at login. Turn that off in Settings, or under
    System Settings -> General -> Login Items.
  EOS
end