cask "lightning-assist" do
  version "2.7.4"
  sha256 "11572828e7841985bde05f7b376410db53b3283e5e39c3ff226097fdfb489ee0"

  url "https://lightning-assist-releases.site/releases/#{version}/Lightning-Assist-#{version}-universal-mac.dmg",
      verified: "lightning-assist-releases.site/"
  name "Lightning Assist"
  desc "Text expander with push-to-talk voice typing and AI commands"
  homepage "https://www.lightning-assist.com/"

  livecheck do
    url "https://api.lightning-assist.com/api/v1/app-versions"
    strategy :json do |json|
      json["data"]&.find { |item| item["env"] == "prod" }&.dig("version")
    end
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "Lightning Assist.app"

  zap trash: [
    "~/Library/Application Support/Lightning Assist",
    "~/Library/Application Support/lightning-assist",
    "~/Library/Logs/Lightning Assist",
    "~/Library/Logs/lightning-assist",
    "~/Library/Preferences/com.app.LightningAssist.plist",
    "~/Library/Saved Application State/com.app.LightningAssist.savedState",
  ]
end
