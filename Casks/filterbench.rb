cask "filterbench" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "7e29ef0520e7e235ae2495fe537cb18b9ef827a9e00b686cf9f3347c90275d90",
         intel: "5c33c0ff1a33d2b0831db7030fcc6a04e68d2f7246e306b3142ad6c7aaf61310"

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
