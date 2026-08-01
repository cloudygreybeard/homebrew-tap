class Spin < Formula
  desc "Randomly pick an item from a list with a spinning text display"
  homepage "https://github.com/cloudygreybeard/spin"
  license "Apache-2.0"
  version "1.2.0"

  on_macos do
    on_intel do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_darwin_amd64.tar.gz"
      sha256 "38c422e4847bf1e492ed50301ec9d4a5fdcb467d7ef8ba0d16d12782af80facf"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_darwin_arm64.tar.gz"
      sha256 "9809e448edac2c3a9267a35f6c7303ef26379f16f3167ca35f36885ee279f3a7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_linux_amd64.tar.gz"
      sha256 "a5871cd3929812320f36d00bec356ccb1cfe90e5ecaa81a203bb5c4b61cc4348"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_linux_arm64.tar.gz"
      sha256 "8a28a610bef43d4c4f186e02c8faf87b29cd655f3a6ccb24540b40fe48e8e2d4"
    end
  end

  def install
    bin.install "spin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spin version")
  end
end
