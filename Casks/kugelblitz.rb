cask "kugelblitz" do
  version "1.6.1"
  sha256 "eaaaa94a84a09ff813143672b75ace73e6a86d63b33ab03346f37863ea15b53a"

  url "https://apps.metaebene.me/dl/kugelblitz/#{version}/Kugelblitz-#{version}.dmg"
  name "Kugelblitz"
  desc "Earth and its neighbors as a 3D globe and atlas on real terrain"
  homepage "https://apps.metaebene.me/en/kugelblitz"

  livecheck do
    url "https://apps.metaebene.me/kugelblitz/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Kugelblitz.app"

  uninstall quit: "me.metaebene.Kugelblitz"

  zap trash: [
    "~/Library/Application Support/me.metaebene.Kugelblitz",
    "~/Library/Caches/me.metaebene.Kugelblitz",
    "~/Library/Containers/me.metaebene.Kugelblitz.Preview",
    "~/Library/Containers/me.metaebene.Kugelblitz.Share",
    "~/Library/HTTPStorages/me.metaebene.Kugelblitz",
    "~/Library/HTTPStorages/me.metaebene.Kugelblitz.binarycookies",
    "~/Library/Preferences/me.metaebene.Kugelblitz.plist",
    "~/Library/Saved Application State/me.metaebene.Kugelblitz.savedState",
    "~/Library/WebKit/me.metaebene.Kugelblitz",
  ]
end
