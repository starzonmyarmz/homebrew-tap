cask "halfwit" do
  version "0.4.0"
  sha256 "06c1d6106eccdaf96575c0b95b3001144fd551139cbaa37751121e8b448aecfa"

  url "https://github.com/starzonmyarmz/halfwit/releases/download/v#{version}/halfwit-#{version}.zip"
  name "Halfwit"
  desc "Octave-divider bass layer for guitar: a fake bassist for two-piece bands"
  homepage "https://github.com/starzonmyarmz/halfwit"

  vst3_plugin "macOS/Halfwit.vst3"
  artifact "macOS/Halfwit.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Halfwit.clap"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
