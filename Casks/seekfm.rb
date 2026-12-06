cask "seekfm" do
  version "0.1-beta.5"
  sha256 "aece814ed99edce997d1b0384ebb8b1028d560fc7f593bc2dc0e64219c389a65"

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
