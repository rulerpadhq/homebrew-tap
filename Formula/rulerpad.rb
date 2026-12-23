class Rulerpad < Formula
  desc "Managed run and continuity layer for coding agents"
  homepage "https://rulerpad.com"
  version "2.0.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.rulerpad.com/v1/archives/v2.0.0/rulerpad-v2.0.0-macos-aarch64.tar.gz"
      sha256 "47882c943a18ea92334efed59418fe5b8453628b5182b951597b9c47eb877b8a"
    end
    on_intel do
      url "https://dl.rulerpad.com/v1/archives/v2.0.0/rulerpad-v2.0.0-macos-x86_64.tar.gz"
      sha256 "9ca64195cca69f0f3feb761d4b7c4790ccfe508fdcf6826de1bc3a11e522db04"
    end
  end
  on_linux do
    on_arm do
      url "https://dl.rulerpad.com/v1/archives/v2.0.0/rulerpad-v2.0.0-linux-aarch64.tar.gz"
      sha256 "cc2f77053cbbf48e0005ff012bb14d16cc27ef892b08c016609f96921907ebb2"
    end
    on_intel do
      url "https://dl.rulerpad.com/v1/archives/v2.0.0/rulerpad-v2.0.0-linux-x86_64.tar.gz"
      sha256 "177ffb151b9b84b9de061f8aacbfc4c3471c8a2722ee94aff53a025cfc5e6883"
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
