cask "mizanseal" do
  arch arm: "arm64", intel: "x64"

  version "1.0.34"
  sha256 arm:   "27967bac08ff05943ba58fc1575bc2b1e29cb2ea1fea965649f59fd7ab97a247",
         intel: "fe367a17416b313b1a5d7f88c6df9e6069f274d6561ae4ac72dca8120e15b261"

  url "https://egphp.com/downloads/mizanseal/MizanSeal-Desktop-#{version}-#{arch}.pkg",
      verified: "egphp.com/downloads/mizanseal/"
  name "MizanSeal"
  desc "Egyptian ETA e-Invoice & e-Receipt USB e-Token signing suite and Form 10 VAT ledger"
  homepage "https://mizanseal.com/"

  livecheck do
    url "https://egphp.com/downloads/mizanseal/desktop-latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  pkg "MizanSeal-Desktop-#{version}-#{arch}.pkg"

  uninstall pkgutil: [
              "com.egphp.mizanseal.desktop",
              "com.egphp.mizanseal.host",
            ],
            delete:  [
              "/Applications/MizanSeal Desktop.app",
              "/Applications/MizanSeal.app",
            ]

  zap trash: [
    "~/Library/Application Support/MizanSeal",
    "~/Library/Application Support/MizanSeal Desktop",
    "~/Library/Preferences/com.egphp.mizanseal.desktop.plist",
  ]
end
