cask "moneypenny" do
  version "1.1.2"
  sha256 "35b4539b8a42dc681c4544b80a30b59d3888538a2d7eab461e480651d1d660ce"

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
