cask "radiotype" do
  version "1.2.1"
  sha256 "a091326bf113a17ca33e0f8602b678bc195d3ea5f1ea135c9758274a8f48fe6b"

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
