class EfnyTerminal < Formula
  desc "A terminal built on gpui and alacritty_terminal"
  homepage "https://github.com/escapefromny/terminal"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/escapefromny/terminal/releases/download/v0.1.0/efny-terminal-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ff3ce25cfe5106392d5eefc943adf10705fcf92fe62b9af707a1a5fecaa1c2a"
    end
    on_intel do
      url "https://github.com/escapefromny/terminal/releases/download/v0.1.0/efny-terminal-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "b2ffa9f53b5d10816003aaafa35909fad92fb7ec49fc11f974ed835f16d7b866"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/escapefromny/terminal/releases/download/v0.1.0/efny-terminal-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "02ea45d6f18aee6b71a27751225fd3bd58702246a12b4545c1f2914d2fbd04df"
    end
    on_intel do
      url "https://github.com/escapefromny/terminal/releases/download/v0.1.0/efny-terminal-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4f9ec960ce64277bc3104924dea6f5dc9746362464432fd266cc7d01472af85"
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
          brew install --cask --no-quarantine escapefromny/tap/efny-terminal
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
