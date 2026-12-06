cask "radiotype" do
  version "1.3.0"
  sha256 "3c1589c3d5355b4a20da001c1e281a83916394fa11bd3b328336693a498b744e"

  url "https://github.com/pentecton/radiotype/releases/download/v#{version}/RadioType-macos-arm64.zip"
  name "RadioType"
  desc "Offline push-to-talk dictation"
  homepage "https://github.com/pentecton/radiotype"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "RadioType.app"

  zap trash: [
    "~/Library/Application Support/RadioType",
    "~/Library/Preferences/com.pentecton.radiotype.plist",
  ]
end
