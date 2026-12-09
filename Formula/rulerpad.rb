class Rulerpad < Formula
  desc "Managed run and continuity layer for coding agents"
  homepage "https://rulerpad.com"
  version "0.1.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.rulerpad.com/v1/archives/v0.1.2/rulerpad-v0.1.2-macos-aarch64.tar.gz"
      sha256 "963b5861eceb8edb506c00cb0ca02a544196934d0bf5b31d5d56003cf39f5d0d"
    end
    on_intel do
      url "https://dl.rulerpad.com/v1/archives/v0.1.2/rulerpad-v0.1.2-macos-x86_64.tar.gz"
      sha256 "f50f0a49a8d109f5445a4143f06095e2fa3a30f530033763c5f36ce2d4ffc05c"
    end
  end
  on_linux do
    on_arm do
      url "https://dl.rulerpad.com/v1/archives/v0.1.2/rulerpad-v0.1.2-linux-aarch64.tar.gz"
      sha256 "70d15be82d8e7a5df1a7cfcbf52d587f2c37fcec07673d87eee0e8e715c33ae1"
    end
    on_intel do
      url "https://dl.rulerpad.com/v1/archives/v0.1.2/rulerpad-v0.1.2-linux-x86_64.tar.gz"
      sha256 "02d7b8fddb620ece03081f39862dda710b8b338ed71eccb4c32e6308169e6e48"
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
