class Rulerpad < Formula
  desc "Managed run and continuity layer for coding agents"
  homepage "https://rulerpad.com"
  version "0.1.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.rulerpad.com/v1/archives/v0.1.3/rulerpad-v0.1.3-macos-aarch64.tar.gz"
      sha256 "3d6617722cbc0713463f33d49a2fe19586a0212f5006796779f717d48f959c03"
    end
    on_intel do
      url "https://dl.rulerpad.com/v1/archives/v0.1.3/rulerpad-v0.1.3-macos-x86_64.tar.gz"
      sha256 "6c85de3e8cb45e64733268dca0301397bf78dbc7c17d725bb27cddcd757c5884"
    end
  end
  on_linux do
    on_arm do
      url "https://dl.rulerpad.com/v1/archives/v0.1.3/rulerpad-v0.1.3-linux-aarch64.tar.gz"
      sha256 "7753de68616791f7931b0855121e03d07e68f1387aafb54713bb5c50852b2d54"
    end
    on_intel do
      url "https://dl.rulerpad.com/v1/archives/v0.1.3/rulerpad-v0.1.3-linux-x86_64.tar.gz"
      sha256 "b4edc5fd20f2fd28ff39017491b44be98ff25df5b9b82fa41144fa3d0493c07b"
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
