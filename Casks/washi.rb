cask "washi" do
  version "1.3.0"
  sha256 "5d8d0635f99a0d22989baf920835109a55b4648e63f35ba115bab9b5ccca51dc"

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
