cask "mizanseal" do
  arch arm: "arm64", intel: "x64"

  version "1.0.40"
  sha256 arm:   "dc405ed4545606936297becfdf5cc094e98586f168931951f29e165f54aba00d",
         intel: "ad6802bb7c264dc49e1ade8ffc2e8190d12268f80ba6c917356891c057282273"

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
