cask "animeko" do
  version "6.5.1"
  sha256 "290d3858dc2a7e6a13c4f52b94f33300c6537c6444c1feda85545a65515ab0e7"

  url "https://github.com/open-ani/animeko/releases/download/v#{version}/ani-#{version}-macos-aarch64.zip"
  name "Animeko"
  desc "Anime player with Bangumi watch tracking"
  homepage "https://github.com/open-ani/animeko"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Ani.app"

  uninstall quit: "me.him188.ani.app.desktop"

  zap trash: [
    "~/Library/Application Support/me.Him188.Ani",
    "~/Library/Caches/me.Him188.Ani",
    "~/Library/Preferences/me.him188.ani.app.desktop.plist",
  ]

  caveats <<~EOS
    Animeko is ad-hoc signed. Gatekeeper may block the first launch.
    See the upstream guide at https://animeko.org/wiki/macos-unable-to-open/
  EOS
end
