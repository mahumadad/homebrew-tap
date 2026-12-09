class Jaiv < Formula
  desc "Watch all your Claude Code agents live, across all your accounts"
  homepage "https://github.com/mahumadad/jaiv"
  # url "https://github.com/mahumadad/jaiv/archive/refs/tags/v0.1.0.tar.gz"
  url "file:///tmp/jaiv-tap-test/jaiv-0.1.0.tar.gz"
  sha256 "cf41ead4eefa6e15cc10fe3c4c61cbb477ddc29f27d5e6c66ebed4a4b3101adc"
  license "GPL-3.0-only"

  depends_on "python@3.15"
  on_macos do
    depends_on "terminal-notifier" => :recommended
  end

  def install
    # The script starts with `#!/usr/bin/env -S python3 -I`: point it at brew's Python, keeping -I.
    inreplace "jaiv", /\A#!.*$/, "#!#{formula_opt_bin("python@3.15")}/python3.15 -I"
    bin.install "jaiv"
    bash_completion.install "completions/jaiv.bash" => "jaiv"
    zsh_completion.install "completions/jaiv.zsh" => "_jaiv"
    man1.install "man/jaiv.1"
  end

  def caveats
    <<~EOS
      Run `jaiv doctor` to see what jaiv detects on this machine. It offers to save
      ~/.config/jaiv/config.toml, where you choose accounts, remote machines and more.
      The README describes every key: #{homepage}
    EOS
  end

  test do
    ENV["HOME"] = testpath
    ENV["LC_ALL"] = "en_US.UTF-8"
    assert_match "jaiv #{version}", shell_output("#{bin}/jaiv --version")
    assert_match "accounts detected", shell_output("#{bin}/jaiv doctor")
  end
end
