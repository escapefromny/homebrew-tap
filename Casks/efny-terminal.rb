cask "efny-terminal" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "9c174811a43f0ef35675678f2d00e0e3788114d45d70d47e4bf118639f195c2c",
         intel: "0ff6c748be6f27cec537f5bc287f74570796c4081953a40b6d965e7c33e4a584"

  url "https://github.com/escapefromny/terminal/releases/download/v#{version}/efny-terminal-#{version}-#{arch}-apple-darwin.app.tar.gz"
  name "Terminal"
  desc "A terminal built on gpui and alacritty_terminal"
  homepage "https://github.com/escapefromny/terminal"

  app "Terminal.app"
  binary "#{appdir}/Terminal.app/Contents/MacOS/efny-terminal"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Terminal.app"]
  end
end
