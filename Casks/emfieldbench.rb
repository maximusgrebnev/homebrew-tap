cask "emfieldbench" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.1"
  sha256 arm:   "373e7c816d09d393f0acd04ea90740f7ef8f384b61f87ae05af69d59c93acc0f",
         intel: "5457a7a01e114d88f144f5804ae681094b2c5166a2029b3ddf90dd4790e25b0a"

  url "https://github.com/maximusgrebnev/emfieldbench/releases/download/v#{version}/EMFieldBench-v#{version}-macos-#{arch}.dmg",
      verified: "github.com/maximusgrebnev/emfieldbench/"
  name "EMFieldBench"
  desc "Full-wave wire and 3D surface electromagnetic & antenna MoM workbench"
  homepage "https://github.com/maximusgrebnev/emfieldbench"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "EMFieldBench.app"
  binary "#{appdir}/EMFieldBench.app/Contents/MacOS/EMFieldBench", target: "emfieldbench"

  zap trash: [
    "~/.emfieldbench",
    "~/Library/Application Support/emfieldbench",
    "~/Library/Caches/EMFieldBench",
  ]

  caveats <<~EOS
    EMFieldBench is currently ad-hoc signed (not yet Apple-notarized).
    If macOS Gatekeeper blocks first launch (when installed without --no-quarantine), run:
      xattr -cr /Applications/EMFieldBench.app

    Both the desktop app (/Applications/EMFieldBench.app) and the CLI (`emfieldbench`) are installed.
  EOS
end
