cask "screen-studio@3" do
  arch arm: "-arm64"

  version "3.4.7-3863"
  sha256 arm:   "eb7cfb6885373a8abdc1fe3145c515cb5191ddbbd264e2afd8de4c7404e71118",
         intel: "326d86c5367c43ba47a41d750842656132561d9b8c818de8a2be9b049c191900"

  url "https://screenstudioassets.com/releases/#{version}/Screen%20Studio-#{version}#{arch}-mac.zip"
  name "Screen Studio"
  desc "Screen recorder and editor"
  homepage "https://screen.studio/"

  livecheck do
    skip "Pinned to a specific v3 release"
  end

  auto_updates true
  conflicts_with cask: "screen-studio"
  depends_on :macos

  app "Screen Studio.app"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.timpler.screenstudio.sfl*",
        "~/Library/Application Support/Screen Studio",
        "~/Library/Caches/com.timpler.screenstudio",
        "~/Library/Caches/com.timpler.screenstudio.ShipIt",
        "~/Library/HTTPStorages/com.timpler.screenstudio",
        "~/Library/Preferences/com.timpler.screenstudio.plist",
        "~/Library/Saved Application State/com.timpler.screenstudio.savedState",
      ],
      rmdir: "~/Screen Studio Projects"

  caveats <<~EOS
    Turn off automatic updates in Screen Studio settings to stay on this version.
  EOS
end
