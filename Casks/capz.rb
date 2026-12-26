cask "capz" do
  arch arm: "aarch64", intel: "x64"

  version "0.24.0"
  sha256 arm:   "b9d96a2ab2114dce0ce3d53f21546c230d49ab21bee5ab272220a918fe03eb6c",
         intel: "b2ee6404821e659aec74e93b1136604b17daf616b87c34c9989ac92dc1a0d1cf"

  url "https://github.com/wadjakorn/capz/releases/download/v#{version}/capz_#{version}_#{arch}.dmg",
      verified: "github.com/wadjakorn/capz/"
  name "capz"
  desc "Screenshot capture and annotation tool"
  homepage "https://github.com/wadjakorn/capz"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :ventura

  app "capz.app"

  zap trash: [
    "~/Library/Application Support/dev.baze.capz",
    "~/Library/Caches/dev.baze.capz",
    "~/Library/Logs/dev.baze.capz",
    "~/Library/Preferences/dev.baze.capz.plist",
    "~/Library/Saved Application State/dev.baze.capz.savedState",
    "~/Library/WebKit/dev.baze.capz",
  ]
end
