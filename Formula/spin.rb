class Spin < Formula
  desc "Randomly pick an item from a list with a spinning text display"
  homepage "https://github.com/cloudygreybeard/spin"
  license "Apache-2.0"
  version "0.1.0"

  on_macos do
    on_intel do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_darwin_amd64.tar.gz"
      sha256 "b9c777ac36cef117a01b38663fea4587cac0191a0fab6f461fc6e9f416eab952"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_darwin_arm64.tar.gz"
      sha256 "b8fa6b7b9961f1e71cd8375e04f8e0eb4a9c21f398b583f8a07b0b95d5afbd40"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_linux_amd64.tar.gz"
      sha256 "a65f5b565d74359ca05f0141eb8e792da5f9193b6e09d9bbeaf072ea79990eea"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_linux_arm64.tar.gz"
      sha256 "76b72125a35ce90682271d89813393683d27b12917a6e38ed611b97a8c565611"
    end
  end

  def install
    bin.install "spin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spin version")
  end
end
