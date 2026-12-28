cask "radiotype" do
  version "1.3.1"
  sha256 "95538b5356b38ce6a8b29494cf9c4cefff8d557fc7309e871f2eda60e9ff23e4"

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
