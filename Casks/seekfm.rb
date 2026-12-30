cask "seekfm" do
  version "0.1-beta.15"
  sha256 "27a36ea869e7e3d4055b1569e695da85cc5a819a3bf592a096c85d53ff9d5a93"

  url "https://github.com/mrlnfchs/homebrew-seekfm/releases/download/v#{version}/SeekFM-#{version.major_minor}.dmg"
  name "SeekFM"
  desc "Turns Apple Music playlists into radio stations"
  homepage "https://quickbrownfuchs.com/seekfm/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SeekFM.app"

  uninstall quit: "com.marlonfuchs.seekfm"

  zap trash: [
    "~/Library/Application Support/SeekFM",
    "~/Library/Containers/com.marlonfuchs.seekfm",
    "~/Library/Preferences/com.marlonfuchs.seekfm.plist",
  ]
end
