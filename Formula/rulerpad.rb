class Rulerpad < Formula
  desc "Managed run and continuity layer for coding agents"
  homepage "https://rulerpad.com"
  version "0.1.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.rulerpad.com/v1/archives/v0.1.1/rulerpad-v0.1.1-macos-aarch64.tar.gz"
      sha256 "73b420f77fba3c719fe65f5cd4adc262a848685a69b8586058885d92103d4f7c"
    end
    on_intel do
      url "https://dl.rulerpad.com/v1/archives/v0.1.1/rulerpad-v0.1.1-macos-x86_64.tar.gz"
      sha256 "67a45fe4c20a006ec71d489e141d8c58251d5dd84f310d06026867b20f9fbcef"
    end
  end
  on_linux do
    on_arm do
      url "https://dl.rulerpad.com/v1/archives/v0.1.1/rulerpad-v0.1.1-linux-aarch64.tar.gz"
      sha256 "778c9bc1919c7565eb8347dbf5a98c5ff75d4c3447f45c5762324239fd19b4c4"
    end
    on_intel do
      url "https://dl.rulerpad.com/v1/archives/v0.1.1/rulerpad-v0.1.1-linux-x86_64.tar.gz"
      sha256 "4c09342167995c2f8e77e1bcdbe92124518ce94c139f60281d0c27da14ee5ccc"
    end
  end

  def install
    bin.install "bin/rulerpad"
    libexec.install Dir["libexec/*"]
    chmod 0755, libexec/"shims/claude"
  end

  def caveats
    <<~EOS
      Rulerpad keeps its shims and shell integration private in:
        #{opt_libexec}/shims
        #{opt_libexec}/shell-integration
      They are added to Rulerpad's own panes only, never to your global PATH.
    EOS
  end

  test do
    assert_match "rulerpad", shell_output("#{bin}/rulerpad --version")
    assert_predicate libexec/"rulerpad-ui", :exist?
    assert_predicate libexec/"shims/claude", :executable?
    assert_predicate libexec/"shell-integration/manifest.json", :exist?
    assert_predicate libexec/"shell-integration/zsh/.zshenv", :exist?
    assert_predicate libexec/"shell-integration/bash/rulerpad.bash", :exist?
  end
end
