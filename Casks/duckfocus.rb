# Source of truth for the Homebrew Cask published to ducksee/homebrew-tap
# (`Casks/duckfocus.rb`).
#
# Users install via:
#   brew install --cask ducksee/tap/duckfocus
#
# Note: The source repo (`ducksee/duckfocus`) stays private; notarized release
# artifacts are published to the public `ducksee/duckfocus-releases` repo (the
# same model as `ducksee/duckterm-hookd-releases`) so Homebrew can fetch them
# anonymously over HTTPS.
cask "duckfocus" do
  version "1.0.0"
  sha256 "1759eeffac4bc830c64d5ea9f534eabc62f3cf883c37e8e8d71fea65664ba31e"

  url "https://github.com/ducksee/duckfocus-releases/releases/download/v#{version}/DuckFocus-#{version}.dmg",
      verified: "github.com/ducksee/duckfocus-releases/"
  name "DuckFocus"
  desc "Auto-hide inactive macOS apps with per-app timers, Focus Mode, and zero permissions"
  homepage "https://github.com/ducksee/duckfocus-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "DuckFocus.app"

  uninstall quit: "com.duckfocus.DuckFocus"

  zap trash: [
    "~/Library/Application Support/DuckFocus",
    "~/Library/Preferences/com.duckfocus.DuckFocus.plist",
  ]
end
