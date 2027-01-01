cask "filterbench" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.2"
  sha256 arm:   "d7cd1cf9b43a0b997feef133022224da20a0d5253636c2ef7eac35851c5b1746",
         intel: "76d236fd7191231c3bb1b43c04fc0431b50bd829e5010d99ad7340f784d093e2"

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
