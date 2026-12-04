cask "vsrustium" do
  arch arm: "arm64", intel: "x64"

  version "1.148.0.2-insider"
  sha256 arm:   "c658862f8f87fb31fb75494022ff8afba8b7ab39c9920652da692746d327a31a",
         intel: "b8cdc7bcd148c4c1439c11b46067936ef789efc5f3fa637e5ad6ece1ec4a6807"

  url "https://github.com/rokartur/vsrustium/releases/download/v#{version}/VSRustium-#{version}-darwin-#{arch}.zip"
  name "VSRustium"
  desc "VS Code, rebuilt in Rust"
  homepage "https://github.com/rokartur/vsrustium"

  livecheck do
    url :url
    strategy :git
    regex(/^v?(\d+(?:\.\d+)+-insider)$/i)
  end

  depends_on macos: :ventura

  app "VSRustium.app"
  binary "#{appdir}/VSRustium.app/Contents/Resources/app/bin/code", target: "vsrustium"

  zap trash: [
    "~/.vsrustium",
    "~/Library/Caches/com.rokartur.vsrustium",
    "~/Library/HTTPStorages/com.rokartur.vsrustium",
    "~/Library/Preferences/com.rokartur.vsrustium.plist",
    "~/Library/Saved Application State/com.rokartur.vsrustium.savedState",
    "~/Library/WebKit/com.rokartur.vsrustium",
  ]
end
