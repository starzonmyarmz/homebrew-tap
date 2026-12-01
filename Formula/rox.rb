class Rox < Formula
  desc "Command-line companion to the Roxel voxel editor"
  homepage "https://github.com/starzonmyarmz/roxel"
  license "MIT"

  on_macos do
    url "https://github.com/starzonmyarmz/roxel/releases/download/v1.6.0/rox-macos.zip"
    sha256 "d6cea17a88b4039ed3d236328dd0bf9d4f87e4b97e9d500718a0a2103692034a"
  end

  on_linux do
    on_intel do
      url "https://github.com/starzonmyarmz/roxel/releases/download/v1.6.0/rox-linux.tar.gz"
      sha256 "748895857dbf009559e7d22c86de27fc553b7045187c60764642e40388264ac9"
    end
  end

  def install
    bin.install "rox"
  end

  test do
    assert_equal "rox #{version}", shell_output("#{bin}/rox --version").strip
  end
end
