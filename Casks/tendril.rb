cask "tendril" do
  version "1.6.0"
  sha256 "8f82725614c95ff1e5f4b0fcef63ba8a4e0c1ea4ded8afc1dc9b483a6919dd18"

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
