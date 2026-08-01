class Spin < Formula
  desc "Randomly pick an item from a list with a spinning text display"
  homepage "https://github.com/cloudygreybeard/spin"
  license "Apache-2.0"
  version "1.1.0"

  on_macos do
    on_intel do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_darwin_amd64.tar.gz"
      sha256 "3809a91137a8c30cccdea6bc93030d132e64a0f31645cc2f8388f8fdb16deaaf"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_darwin_arm64.tar.gz"
      sha256 "b1228ae09f7e270835cf02fa38045f66addd8aabfdbfbfd5814344f2f15acdd3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_linux_amd64.tar.gz"
      sha256 "91a3d3b23f0fd723c3be740c7fa3c79e0a1f9dfb444dccd0c29f8bf942d3f437"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_linux_arm64.tar.gz"
      sha256 "fb92f98f04b60a0e2166ae6e51218e3144f8803b20a535f2a1f73b15aa761f5c"
    end
  end

  def install
    bin.install "spin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spin version")
  end
end
