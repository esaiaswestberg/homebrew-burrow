cask "burrow" do
  version "1.1.0"
  sha256 "cd6b023df348b19ea8be47149b6a5d14c13648bc3b6e51c3a00818622f9cba96"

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
