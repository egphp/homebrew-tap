cask "mizanseal" do
  arch arm: "arm64", intel: "x64"

  version "1.0.41"
  sha256 arm:   "da5e3a8fa67d34180660d0e0b57cb3a3f352604cacf22713f28c915121e3d695",
         intel: "2c9a960bc4bd43d2627577fcfb2f8d1035a6c4f77ef7250588530e96518e4c98"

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
