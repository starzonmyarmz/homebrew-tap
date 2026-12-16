cask "patina" do
  version "2.0.0"
  sha256 "35985e0b3fa9a2123c86d5453a4773b7416c3afc0de2f9d143a477482a90fab6"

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
