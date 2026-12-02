cask "radiotype" do
  version "1.0.0"
  sha256 "c5c8c4ae4ad6afb40044f96fa69ed690570c593a68e888340b339cfceb42bc53"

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
