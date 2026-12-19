cask "hatchet" do
  version "0.1.0"
  sha256 "b86ac871c5e37d725d22dd289cb0d35506331fefff21cece03d7ed26be5fcbcc"

  url "https://github.com/starzonmyarmz/hatchet/releases/download/v#{version}/hatchet-#{version}.zip"
  name "Hatchet"
  desc "Hardcore fuzz built to hit an amp, from buzzsaw to splat: a VST3 and CLAP plugin"
  homepage "https://github.com/starzonmyarmz/hatchet"

  vst3_plugin "macOS/Hatchet.vst3"
  artifact "macOS/Hatchet.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Hatchet.clap"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
