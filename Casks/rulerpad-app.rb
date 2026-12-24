cask "rulerpad-app" do
  version "0.2.0"
  sha256 "591fcc40d14c8f66ac3184106db2fab7a21d1f39408a2c08f5a7d048b0a5b22b"

  url "https://dl.rulerpad.com/v1/archives/desktop/v#{version}/Rulerpad.dmg"
  name "Rulerpad"
  desc "Desktop workspace for coding agents"
  homepage "https://rulerpad.com/"

  auto_updates true
  depends_on arch: :arm64, macos: ">= :ventura"

  app "Rulerpad.app"
end
