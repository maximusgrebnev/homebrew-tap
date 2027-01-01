cask "emfieldbench" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.1"
  sha256 arm:   "9b2e1cbf37e731eb12cfad4e6f9e74de302b885b64b80cb225e55054f1d0b7f4",
         intel: "87f2bbaf75aa32e6108d3742f96b2dbbedfb8af6ebe51495fc9ffd526e26e6a2"

  url "https://github.com/maximusgrebnev/emfieldbench/releases/download/v#{version}/EMFieldBench-v#{version}-macos-#{arch}.dmg",
      verified: "github.com/maximusgrebnev/emfieldbench/"
  name "EMFieldBench"
  desc "Full-wave wire, 3D surface & multilayer PCB dielectric MoM antenna workbench"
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
