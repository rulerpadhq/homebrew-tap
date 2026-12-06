cask "rulerpad-app" do
  version "0.1.1"
  sha256 "31dc2e5d94370b8f3757a1877c2bd1d26942b48780b68b746540dcf68c3c22ba"

  url "https://dl.rulerpad.com/v1/archives/desktop/v#{version}/Rulerpad-#{version}.dmg"
  name "Rulerpad"
  desc "Desktop workspace for coding agents"
  homepage "https://rulerpad.com/"

  depends_on arch: :arm64, macos: ">= :ventura"

  app "Rulerpad.app"
end
