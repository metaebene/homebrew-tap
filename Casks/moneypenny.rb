cask "moneypenny" do
  version "1.1.1"
  sha256 "8ce05240228a335177e18a8616a412a425b2fb89c489b619757feeac4f5cd48e"

  url "https://apps.metaebene.me/dl/moneypenny/#{version}/Moneypenny-#{version}.dmg"
  name "Moneypenny"
  desc "MCP server giving language models read-only access to MoneyMoney"
  homepage "https://apps.metaebene.me/en/moneypenny"

  livecheck do
    url "https://apps.metaebene.me/moneypenny/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Moneypenny.app"

  uninstall launchctl: "me.metaebene.moneypenny.agent",
            quit:      "me.metaebene.moneypenny"

  zap trash: [
    "~/Library/Caches/me.metaebene.moneypenny",
    "~/Library/HTTPStorages/me.metaebene.moneypenny",
    "~/Library/Preferences/me.metaebene.moneypenny.plist",
  ]
end
