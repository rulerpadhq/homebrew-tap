cask "rulerpad-app" do
  version "0.1.2"
  sha256 "d34d09a80c7cd2686cbabe40bdac4d413b7014a8fe02a237c275d969e829f6bf"

  url "https://dl.rulerpad.com/v1/archives/desktop/v#{version}/Rulerpad-#{version}.dmg"
  name "Rulerpad"
  desc "Desktop workspace for coding agents"
  homepage "https://rulerpad.com/"

  auto_updates true
  depends_on arch: :arm64, macos: ">= :ventura"

  app "Rulerpad.app"
end
