cask "burrow" do
  version "1.0.0"
  sha256 "921f0f3b46b3e1773d0a8b864892022f231f3cc239e4ab7dc3f227c6c2bc910f"

  url "https://github.com/esaiaswestberg/burrow/releases/download/v#{version}/Burrow-#{version}.dmg"
  name "Burrow"
  desc "Menu bar app for SSH port tunnels"
  homepage "https://github.com/esaiaswestberg/burrow"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Burrow.app"

  uninstall quit: "io.github.esaiaswestberg.burrow"

  zap trash: [
    "~/.config/burrow",
    "~/Library/Caches/io.github.esaiaswestberg.burrow",
    "~/Library/HTTPStorages/io.github.esaiaswestberg.burrow",
    "~/Library/Preferences/io.github.esaiaswestberg.burrow.plist",
  ]
end
