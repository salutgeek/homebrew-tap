cask "zed-dev" do
  version "2026.12.23.5"
  sha256 "668551895c6d9f104edaec7d07fc7828e6f520f8274b4ae8d4d04615665e349f"

  url "https://github.com/salutgeek/zed/releases/download/zed-dev-#{version}/Zed-Dev-#{version}-arm64.zip"
  name "Zed Dev"
  desc "Unofficial build of the Zed editor with easier-to-read agent chats"
  homepage "https://github.com/salutgeek/zed"

  livecheck do
    url :url
    regex(/^zed-dev-(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Zed Dev.app"
  binary "#{appdir}/Zed Dev.app/Contents/MacOS/cli", target: "zed-dev"

  # Settings and extensions are shared with the official Zed, so they are left alone.
  zap trash: [
    "~/Library/Application Support/Zed/db/0-dev",
    "~/Library/Caches/dev.zed.Zed-Dev",
    "~/Library/HTTPStorages/dev.zed.Zed-Dev",
    "~/Library/Preferences/dev.zed.Zed-Dev.plist",
    "~/Library/Saved Application State/dev.zed.Zed-Dev.savedState",
  ]

  caveats <<~EOS
    Zed Dev is not signed by an Apple developer account, so macOS blocks it the
    first time. To allow it, open System Settings > Privacy & Security and
    click "Open Anyway".
  EOS
end
