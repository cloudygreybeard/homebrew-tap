class Longsocks < Formula
  desc "A CLI tool"
  homepage "https://github.com/cloudygreybeard/longsocks"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_darwin_amd64.tar.gz"
      sha256 "2c44ba70bb1713a7383a5e7232a8a59120e8d50a32e8b541cdde34072926e449"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_darwin_arm64.tar.gz"
      sha256 "6ce36fc7534c9fc5efc6e35f5fcd0b0cfa38b33799ed3e04d58db52c5957a891"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_linux_amd64.tar.gz"
      sha256 "eb5ea7a3d9a2adf82f856f2c1cc77dfde3c40c460436187e441ffcd2ff5ec060"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_linux_arm64.tar.gz"
      sha256 "ac3ab506093a5c5c235ddfca75c0e4ad4007128ed5335e77c4fbd7f7dcab53d5"
    end
  end

  def install
    bin.install "longsocks"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/longsocks version")
  end
end
