cask "tendril" do
  version "1.9.0"
  sha256 "de75f52efaa565a78d5c44aa60c0ce3cb7c5dbe68427068c58e80ce710ff95cd"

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
