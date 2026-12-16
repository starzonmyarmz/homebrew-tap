cask "hahaha" do
  version "0.2.0"
  sha256 "f2d9ad7237b986fc5a9ac4d6f0e6fa71538bd3034430930dd96a5cb026467ce8"

  url "https://github.com/starzonmyarmz/hahaha/releases/download/v#{version}/hahaha-#{version}.zip"
  name "Ha Ha Ha"
  desc "Tempo-synced stutter and beat repeat, from rolls to tape stops: a VST3 and CLAP plugin"
  homepage "https://github.com/starzonmyarmz/hahaha"

  vst3_plugin "macOS/Ha Ha Ha.vst3"
  artifact "macOS/Ha Ha Ha.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Ha Ha Ha.clap"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
