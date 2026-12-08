cask "notch-studio" do
  version "1.0.0"
  sha256 "b4e6f8085bbb1aa9533dbc4219bbcf5de2199fcfd6b97fcb96b739d464dd377a"

  url "https://github.com/Dark-Shaun/NotchStudio/releases/download/v#{version}/NotchStudio-#{version}.dmg"
  name "Notch Studio"
  desc "Design your own MacBook notch island"
  homepage "https://dark-shaun.github.io/NotchStudio/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Notch Studio.app"

  zap trash: [
    "~/Library/Containers/com.notchstudio.NotchStudio",
    "~/Library/Preferences/com.notchstudio.NotchStudio.plist",
  ]

  caveats <<~EOS
    Notch Studio isn't notarized yet, so macOS asks you to confirm it the first time.
    Open it once, then click Open Anyway in System Settings > Privacy & Security.
    Or run:
      xattr -dr com.apple.quarantine "#{appdir}/Notch Studio.app"
  EOS
end
