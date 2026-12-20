cask "audio-plugins" do
  version :latest
  sha256 :no_check

  url "https://raw.githubusercontent.com/starzonmyarmz/homebrew-tap/HEAD/README.md"
  name "Audio plugins"
  desc "Every VST3 and CLAP plugin in this tap"
  homepage "https://github.com/starzonmyarmz/homebrew-tap#audio-plugins"

  depends_on cask: [
    "starzonmyarmz/tap/altitude",
    "starzonmyarmz/tap/ghosted",
    "starzonmyarmz/tap/hahaha",
    "starzonmyarmz/tap/halfwit",
    "starzonmyarmz/tap/hatchet",
    "starzonmyarmz/tap/patina",
    "starzonmyarmz/tap/shrieker",
    "starzonmyarmz/tap/sputnik",
    "starzonmyarmz/tap/ventricle",
  ]

  stage_only true
end
