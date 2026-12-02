cask "vsrustium" do
  arch arm: "arm64", intel: "x64"

  version "1.148.0.1-insider"
  sha256 arm:   "7c7d7da8ed99bb928b502321d920523a579148615aea67630a2d93e2c7311371",
         intel: "eefddbf90de7339349c91d72c744c3e0646a0ef081315f82b80cf2b83c7f99d7"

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
