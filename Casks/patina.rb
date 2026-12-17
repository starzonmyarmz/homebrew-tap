cask "patina" do
  version "2.1.0"
  sha256 "0da9504a129810a4dbdc6cf5d04e65119850e9abc73ed7692e1b48d086aa5966"

  url "https://github.com/starzonmyarmz/patina/releases/download/v#{version}/patina-#{version}.zip"
  name "Patina"
  desc "A polysynth plugin (VST3 + CLAP) and Mac app in Rust"
  homepage "https://github.com/starzonmyarmz/patina"

  vst3_plugin "macOS/Patina.vst3"
  artifact "macOS/Patina.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Patina.clap"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
