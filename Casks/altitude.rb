cask "altitude" do
  version "0.4.0"
  sha256 "f9097844e1311ff7d073d46356284d77a6463c2118c523e45d3bbdf300686222"

  url "https://github.com/starzonmyarmz/altitude/releases/download/v#{version}/altitude-#{version}.zip"
  name "Altitude"
  desc "Stacked octaves, from cave to peak: a VST3 and CLAP plugin"
  homepage "https://github.com/starzonmyarmz/altitude"

  vst3_plugin "macOS/Altitude.vst3"
  artifact "macOS/Altitude.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Altitude.clap"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
