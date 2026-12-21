cask "seekfm" do
  version "0.1-beta.12"
  sha256 "bc14d800f777afe1a0ad8d19930b4e4e6999ce74c864abd4ecddd57561b2fb31"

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
