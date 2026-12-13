cask "rulerpad-app" do
  version "0.1.3"
  sha256 "a813267b18dfe9c61ced7425aa596a16e828be2579898d21e933258502d9b607"

  url "https://dl.rulerpad.com/v1/archives/desktop/v#{version}/Rulerpad.dmg"
  name "Rulerpad"
  desc "Desktop workspace for coding agents"
  homepage "https://rulerpad.com/"

  auto_updates true
  depends_on arch: :arm64, macos: ">= :ventura"

  app "Rulerpad.app"
end
