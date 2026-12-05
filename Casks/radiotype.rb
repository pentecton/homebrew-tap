cask "radiotype" do
  version "1.1.0"
  sha256 "31a8c6fa21ceaa60dd66bafa73e62ebb1325c93084dff445b4023098c06cdeed"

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
