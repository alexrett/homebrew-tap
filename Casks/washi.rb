cask "washi" do
  version "1.6.1"
  sha256 "499e7a071ad57dd17299712a65776788b1bc08143866c9914d0aba7d737aac1f"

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
