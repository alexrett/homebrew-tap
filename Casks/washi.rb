cask "washi" do
  version "1.7.0"
  sha256 "9bb92291bc69629efb7642e2e92bf0404c7d459e79ce013f50da000a9102fdfb"

  url "https://github.com/alexrett/washi/releases/download/v#{version}/Washi.dmg"
  name "Washi"
  desc "Native WYSIWYG Markdown editor with AI assistant, git sync and export"
  homepage "https://github.com/alexrett/washi"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Washi.app"

  zap trash: [
    "~/Library/Application Support/dev.malikov.washi",
    "~/Library/Preferences/dev.malikov.washi.plist",
    "~/Library/Saved Application State/dev.malikov.washi.savedState",
  ]
end
