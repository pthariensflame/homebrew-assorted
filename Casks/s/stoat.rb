cask "stoat" do
  arch arm:   "arm64",
       intel: "x64"

  version "1.6.0"
  sha256 arm:   "680fa54a1715962016ba80ae7920551802d68413075edaa06cec79c69dfd6922",
         intel: "a822c72c9cec41f06a2a194fa4357b02c1e05a2409e51cfe4901b1ce1ce22fd8"

  url "https://github.com/stoatchat/for-desktop/releases/download/v#{version}/Stoat-darwin-#{arch}-#{version}.zip"
  name "Stoat"
  desc "Open-source community-oriented chat app client"
  homepage "https://stoat.chat/"

  livecheck do
    url "https://github.com/stoatchat/for-desktop.git"
    regex(/v?(\d+(?:\.\d+)*)/)
    strategy :git
  end

  depends_on macos: :ventura

  app "Stoat.app"

  zap trash: [
    "~/Library/Application Support/stoat-desktop",
    "~/Library/Caches/com.electron.stoat",
    "~/Library/Caches/com.electron.stoat.ShipIt",
    "~/Library/HTTPStorages/com.electron.stoat",
    "~/Library/Preferences/com.electron.stoat.plist",
  ]
end
