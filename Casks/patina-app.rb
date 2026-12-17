cask "patina-app" do
  version "2.1.0"
  sha256 "c3dbff7aca4845163ae5bfd432f35ee531966d6dc045b437215bf11e9244f6b1"

  url "https://github.com/starzonmyarmz/patina/releases/download/v#{version}/patina-app-#{version}.zip"
  name "Patina"
  desc "Polysynth that runs without a DAW"
  homepage "https://github.com/starzonmyarmz/patina"

  depends_on macos: :big_sur

  app "Patina.app"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "com.iamdanielmarino.patina"
end
