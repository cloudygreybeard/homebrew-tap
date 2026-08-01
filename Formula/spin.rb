class Spin < Formula
  desc "Randomly pick an item from a list with a spinning text display"
  homepage "https://github.com/cloudygreybeard/spin"
  license "Apache-2.0"
  version "1.3.0"

  on_macos do
    on_intel do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_darwin_amd64.tar.gz"
      sha256 "3056f198d10b54bea0a835109eb997035a6dea57bc1ad4ce015973ccbae19c60"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_darwin_arm64.tar.gz"
      sha256 "9d0eb47277284af92f74be47587b79b1c439866a08cbcf98c7b570b4e66a5f77"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_linux_amd64.tar.gz"
      sha256 "8a60fe46c176fb4a32ab855783f777b3e7ed5d1d88dd1f2025d8e528178c9cfe"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_linux_arm64.tar.gz"
      sha256 "8ad5dc6126319e27c14791f11649e2d3a5ef8395498cb5fed3d1cc2ba5124185"
    end
  end

  def install
    bin.install "spin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spin version")
  end
end
