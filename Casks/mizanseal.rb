cask "mizanseal" do
  arch arm: "arm64", intel: "204aa83dab757a03a5bb3e7f4fe7a2d60240fb03eca593b66d351199e43c80dc"

  version "1.0.39"
  sha256 arm:   "ba728c415df471e72ed645d81b12070dd24366586177804d4cec027c6b82d28c",
         intel: "204aa83dab757a03a5bb3e7f4fe7a2d60240fb03eca593b66d351199e43c80dc"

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
