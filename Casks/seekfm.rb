cask "seekfm" do
  version "0.1-beta.14"
  sha256 "3eee8262c9dc4ce528627000dbffbbdade3c558ce8982b7e768251a7d2bc94c7"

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
