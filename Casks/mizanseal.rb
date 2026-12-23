cask "mizanseal" do
  arch arm: "arm64", intel: "x64"

  version "1.0.33"
  sha256 arm:   "9020c4a5c8dcd9622ebb1495c3757034781b59342fba331f583db47fe3d4d1dd",
         intel: "01c777e445de4fc850ef2bae38a0ef4174c4c3178eb6c37216831865d17490c1"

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
