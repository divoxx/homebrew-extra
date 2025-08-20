cask "wowup-cf" do
  arch arm: "-arm64"

  version "2.20.0"

  sha256 arm: "28dd69a090d0b1bb8317fb1967491fae13c40476a67e67aed14a544600f226fb",
    intel: "3da6069b9dec9478ccaf6bf3ecb0363c4dbb8106c02f96c295d1f263a5dc18ae"

  url "https://github.com/WowUp/WowUp.CF/releases/download/v#{version}/WowUp-CF-#{version}#{arch}.dmg",
    verified: "github.com/WowUp/WowUp.CF/"
  name "WowUp (CurseForge)"
  desc "World of Warcraft addon manager, CurseForge edition"
  homepage "https://wowup.io/"

  auto_updates true
  depends_on macos: ">= :catalina"

  app "WowUp-CF.app"

  uninstall quit: "io.wowup.jliddev"

  zap trash: [
    "~/Library/Application Support/WowUp",
    "~/Library/Logs/WowUp",
    "~/Library/Preferences/io.wowup.jliddev.plist",
    "~/Library/Saved Application State/io.wowup.jliddev.savedState",
  ]
end
