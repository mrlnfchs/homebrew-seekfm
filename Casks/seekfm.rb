cask "seekfm" do
  version "0.1-beta.3"
  sha256 "9fdd62499b4c3b9e8a06b5d921788b0627c83109c0fb518ff6ec1e780d326ec5"

  url "https://github.com/mrlnfchs/homebrew-seekfm/releases/download/v#{version}/SeekFM-#{version.major_minor}.dmg"
  name "SeekFM"
  desc "Turns Apple Music playlists into radio stations"
  homepage "https://github.com/mrlnfchs/homebrew-seekfm"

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
    "~/Library/Preferences/com.marlonfuchs.seekfm.plist",
  ]
end
