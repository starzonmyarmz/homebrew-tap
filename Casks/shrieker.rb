cask "shrieker" do
  version "0.3.0"
  sha256 "b1f1871339be523c03f9bee550d92c050dd9b279200cabdce1c6ffbc406921b1"

  url "https://github.com/starzonmyarmz/shrieker/releases/download/v#{version}/shrieker-#{version}.zip"
  name "Shrieker"
  desc "Guitar feedback that blooms, chirps, squabbles and jumps harmonics."
  homepage "https://github.com/starzonmyarmz/shrieker"

  vst3_plugin "macOS/Shrieker.vst3"
  artifact "macOS/Shrieker.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Shrieker.clap"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
