cask "rscode" do
  arch arm: "arm64", intel: "x64"

  version "1.151.0.3"
  sha256 arm:   "330f4b5f87783bfe45c67f1d2613dea91facc72f18aa24d4611ddfffb3323184",
         intel: "810ff2651e70a7da054b8bc93ba5510cb8d1a0ddf5ad4a047fe98970a5533434"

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
