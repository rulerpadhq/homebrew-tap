class Rulerpad < Formula
  desc "Managed run and continuity layer for coding agents"
  homepage "https://rulerpad.com"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.rulerpad.com/v1/archives/v0.2.0/rulerpad-v0.2.0-macos-aarch64.tar.gz"
      sha256 "b3f04f1fddb158ef6bd52372e03d71aecc4d9c4d3e2abc416b3c5374bd20c215"
    end
    on_intel do
      url "https://dl.rulerpad.com/v1/archives/v0.2.0/rulerpad-v0.2.0-macos-x86_64.tar.gz"
      sha256 "8a5bafd322fe486cfda1f6b91f65708b0fbe7a02f53b1d78b4583fcbbc473ee3"
    end
  end
  on_linux do
    on_arm do
      url "https://dl.rulerpad.com/v1/archives/v0.2.0/rulerpad-v0.2.0-linux-aarch64.tar.gz"
      sha256 "d06140a775f3bc6c75d20a376453915335df517d076448b9171fc9771b6211b1"
    end
    on_intel do
      url "https://dl.rulerpad.com/v1/archives/v0.2.0/rulerpad-v0.2.0-linux-x86_64.tar.gz"
      sha256 "dfabe0eda84cfaac552520ddf123bfbb3dfd39492f61811a656f565b68854d62"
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
