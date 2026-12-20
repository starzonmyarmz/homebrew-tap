cask "ventricle" do
  version "0.1.0"
  sha256 "baea99c5e69a232eef789451d269f0c92ff7f217cafa6ea6c87f490461746ab9"

  url "https://github.com/starzonmyarmz/ventricle/releases/download/v#{version}/ventricle-#{version}.zip"
  name "Ventricle"
  desc "Turns any voice, guitar or bass into screamed and growled metal vocals."
  homepage "https://github.com/starzonmyarmz/ventricle"

  vst3_plugin "macOS/Ventricle.vst3"
  artifact "macOS/Ventricle.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Ventricle.clap"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
