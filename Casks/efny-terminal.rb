cask "efny-terminal" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "5cc32b9b093e86f4e07fc0c885aa28eec814aab5fda9a50cacfe73e5c651c175",
         intel: "d2eca45bf5b49252880fa803e0c09d7763b3cce81b95af865f1e6d3ed3b92e73"

  url "https://github.com/escapefromny/terminal/releases/download/v#{version}/efny-terminal-#{version}-#{arch}-apple-darwin.app.tar.gz"
  name "EFNY Terminal"
  desc "A terminal built on gpui and alacritty_terminal"
  homepage "https://github.com/escapefromny/terminal"

  app "EFNY Terminal.app"
  binary "#{appdir}/EFNY Terminal.app/Contents/MacOS/efny-terminal"

  caveats <<~EOS
    EFNY Terminal is ad-hoc signed. If macOS Gatekeeper blocks it on first launch, run:
      xattr -dr com.apple.quarantine "#{appdir}/EFNY Terminal.app"
  EOS
end
