cask "ghosted" do
  version "0.3.0"
  sha256 "bc84ba42047405f1f41aa71553f2898b94d2a95f4c02146f2b024e194a6f2f5a"

  url "https://github.com/starzonmyarmz/ghosted/releases/download/v#{version}/ghosted-#{version}.zip"
  name "Ghosted"
  desc "Drifting double-tracking ghosts, from ADT to slapback: a VST3 and CLAP plugin"
  homepage "https://github.com/starzonmyarmz/ghosted"

  vst3_plugin "macOS/Ghosted.vst3"
  artifact "macOS/Ghosted.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Ghosted.clap"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
