cask "seekfm" do
  version "0.1-beta.16"
  sha256 "7f6332d7cca054ca25a1f6e125815b5a2d1bc1b994bee702911429f7f04af260"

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
