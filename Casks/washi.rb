cask "washi" do
  version "1.4.2"
  sha256 "f5155f3bdff97e9e090ab2cd73d8de91af62445f66975e2aca1b376459f7649a"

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
