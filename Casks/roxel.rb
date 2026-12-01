cask "roxel" do
  version "1.6.0"
  sha256 "a3b6aa255648c51ba5bb02ca2f2e92fff5576ecd184a8be0d0bf86011ae8474d"

  url "https://github.com/starzonmyarmz/roxel/releases/download/v#{version}/Roxel-macos.zip"
  name "Roxel"
  desc "Voxel editor"
  homepage "https://github.com/starzonmyarmz/roxel"

  app "Roxel.app"

  zap trash: "~/Library/Application Support/roxel"

  caveats <<~EOS
    Roxel is self-signed and not notarized, so macOS blocks its first launch.
    Right-click Roxel.app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine #{appdir}/Roxel.app
  EOS
end
