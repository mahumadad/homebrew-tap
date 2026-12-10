class Jaiv < Formula
  desc "Watch all your Claude Code agents live, across all your accounts"
  homepage "https://github.com/mahumadad/jaiv"
  url "https://github.com/mahumadad/jaiv/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "62fd5a965379c323c95f0f030e6b7270c44edf73ee572a3dfcdaeae02f61da6f"
  license "MIT"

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
