cask "animeko" do
  arch arm: "aarch64", intel: "x86_64"

  version "6.4.1"
  sha256 arm:   "6120e1adcdb4175eb4f3f0d3385ffaaf28c2bb775dd1ed3a427a114bec36100c",
         intel: "67f56ab442aec2a71bad5dfa0f9a8616caeafceb2312ae439621e06abe32227d"

  url "https://github.com/open-ani/animeko/releases/download/v#{version}/ani-#{version}-macos-#{arch}.zip"
  name "Animeko"
  desc "Anime player with Bangumi watch tracking"
  homepage "https://github.com/open-ani/animeko"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  # The bundle plist says 10.13, but its mpv playback engine targets macOS 12.
  depends_on macos: :monterey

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
