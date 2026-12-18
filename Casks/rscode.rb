cask "rscode" do
  arch arm: "arm64", intel: "x64"

  version "1.151.0.4"
  sha256 arm:   "7f093ca55309f7a580dd183bdca15a8efb918dfe1631d8b0366bcb8299950ea3",
         intel: "1d4932d29a0447a3098ff0a167890a2b1a761efb52d25ed26ddfa813cc4ac629"

  url "https://github.com/rokartur/rscode/releases/download/v#{version}/RSCode-#{version}-darwin-#{arch}.zip"
  name "RSCode"
  desc "Visual Studio Code, rebuilt in Rust"
  homepage "https://rscode.app/"

  # Upstream publishes per-platform releases (e.g. a Windows-only one), so only
  # count a release once both macOS zips are attached to it.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      arches = %w[arm64 x64]
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        version = release["tag_name"]&.[](regex, 1)
        next if version.blank?

        assets = release["assets"]&.map { |asset| asset["name"] } || []
        next unless arches.all? { |arch| assets.include?("RSCode-#{version}-darwin-#{arch}.zip") }

        version
      end
    end
  end

  depends_on macos: :ventura

  app "RSCode.app"
  binary "#{appdir}/RSCode.app/Contents/Resources/app/bin/code", target: "rscode"

  zap trash: [
    "~/.rscode",
    "~/Library/Application Support/RSCode",
    "~/Library/Caches/com.rokartur.rscode",
    "~/Library/Caches/com.rokartur.rscode.ShipIt",
    "~/Library/HTTPStorages/com.rokartur.rscode",
    "~/Library/Preferences/com.rokartur.rscode.plist",
    "~/Library/Saved Application State/com.rokartur.rscode.savedState",
    "~/Library/WebKit/com.rokartur.rscode",
  ]
end
