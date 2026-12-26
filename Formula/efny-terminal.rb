class EfnyTerminal < Formula
  desc "A terminal built on gpui and alacritty_terminal"
  homepage "https://github.com/escapefromny/terminal"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/escapefromny/terminal/releases/download/v0.1.1/efny-terminal-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "398b09e5b7123120f704fd4bda24604f66907e49e09d90d8f6f24899e37537c3"
    end
    on_intel do
      url "https://github.com/escapefromny/terminal/releases/download/v0.1.1/efny-terminal-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "15013831c8227733395c35aa5fc13a0e764d43b4d0c4168863dfec47082dd5d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/escapefromny/terminal/releases/download/v0.1.1/efny-terminal-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c430c7d4c537a4a1465a9d68470072d8f2d31dc0970b0f45301e802fad3268c1"
    end
    on_intel do
      url "https://github.com/escapefromny/terminal/releases/download/v0.1.1/efny-terminal-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c82cff51f6c560789c263ef29fb14e1bb995fa773e78888477ea13620cb2c402"
    end
  end

  def install
    bin.install "efny-terminal"
    if OS.linux?
      share.install Dir["share/*"]
      inreplace share/"applications/org.escapefromny.Terminal.desktop",
                "Exec=efny-terminal",
                "Exec=#{opt_bin}/efny-terminal"
    end
  end

  def caveats
    if OS.mac?
      <<~EOS
        This formula installs the CLI binary only. For the macOS .app bundle in /Applications:
          brew install --cask escapefromny/tap/efny-terminal
      EOS
    else
      <<~EOS
        A desktop entry and icons were installed to:
          #{opt_share}/applications/org.escapefromny.Terminal.desktop
          #{opt_share}/icons/hicolor

        If your desktop environment does not search Homebrew's share directory,
        add #{HOMEBREW_PREFIX}/share to XDG_DATA_DIRS or symlink the launcher into
        ~/.local/share/applications/.
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/efny-terminal --version")
  end
end
