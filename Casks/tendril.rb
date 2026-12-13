cask "tendril" do
  version "1.5.0"
  sha256 "0b30f8237b25415346b2755db710b84dfc7514d4a593209a9813bfefac71eb17"

  url "https://github.com/starzonmyarmz/tendril/releases/download/v#{version}/Tendril_#{version}_universal.dmg"
  name "Tendril"
  desc "Make generative art with blocks and p5.js"
  homepage "https://github.com/starzonmyarmz/tendril"

  auto_updates true

  app "Tendril.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Tendril.app"],
        writable_paths: ["Tendril.app"],
        writable_base:  :appdir
  end

  uninstall quit: "com.iamdanielmarino.tendril"

  zap trash: [
    "~/Library/Application Support/com.iamdanielmarino.tendril",
    "~/Library/Caches/com.iamdanielmarino.tendril",
    "~/Library/WebKit/com.iamdanielmarino.tendril",
  ]
end
