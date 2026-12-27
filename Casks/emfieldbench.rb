cask "emfieldbench" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "9b9f7cb993268d56ee06c63f40b1c25b58ef75e6eb27a9efd3f91a5d1c614b02",
         intel: "38b98c26d922b6bfdf9600724970aa592991b3cba61c567c7e3a9d7cf062d011"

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
