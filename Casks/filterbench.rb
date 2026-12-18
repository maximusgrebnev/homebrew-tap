cask "filterbench" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.4"
  sha256 arm:   "ad242f0a135a71944ae17953c6ef233dbb28f762af974031e3bf0bdf6f5e21ad",
         intel: "6fd2153fded892f209ea52994a2a81a38ecc89cc8d4e8528a502633a1940ef66"

  url "https://github.com/maximusgrebnev/filterbench/releases/download/v#{version}/FilterBench-v#{version}-macos-#{arch}.dmg",
      verified: "github.com/maximusgrebnev/filterbench/"
  name "FilterBench"
  desc "Self-verifying RF, analog, and digital filter synthesis workbench"
  homepage "https://filterbench.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "FilterBench.app"
  binary "#{appdir}/FilterBench.app/Contents/MacOS/FilterBench", target: "filterbench"

  zap trash: [
    "~/.filterbench",
    "~/Library/Caches/FilterBench",
  ]

  caveats <<~EOS
    FilterBench is currently ad-hoc signed (not yet Apple-notarized).
    If macOS Gatekeeper blocks first launch (when installed without --no-quarantine), run:
      xattr -cr /Applications/FilterBench.app

    Both the desktop app (/Applications/FilterBench.app) and the CLI (`filterbench`) are installed.
  EOS
end
