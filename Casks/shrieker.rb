cask "shrieker" do
  version "0.2.0"
  sha256 "e476ce0f5dfdbf45450908def2648ca65d7f73b90a383ee1121136a5718eabb4"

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
