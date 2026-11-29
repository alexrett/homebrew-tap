cask "washi" do
  version "1.1.0"
  sha256 "061597dd083af7e61713d3a1990d423d6bd60f19ff128156062796c0d344b379"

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
