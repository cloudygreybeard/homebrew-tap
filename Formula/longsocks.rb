class Longsocks < Formula
  desc "A CLI tool"
  homepage "https://github.com/cloudygreybeard/longsocks"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_darwin_amd64.tar.gz"
      sha256 "6433c6f8df277ec2fc23de7eca6b2829213a7258e6448a0898b80f51046c29c8"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_darwin_arm64.tar.gz"
      sha256 "baf32b5e963833e7273e299e20ef46306234b62ba74ca41e89980cb8c4fee898"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_linux_amd64.tar.gz"
      sha256 "ce74c88905bf9756fb5db21ec93284a0af65dc47ae1368aeae0786a7a7fc6984"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_linux_arm64.tar.gz"
      sha256 "5df138eb61721dc03b13ba78ac95b1ee3a71e18780269b9792cadec1af2b1c70"
    end
  end

  def install
    bin.install "longsocks"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/longsocks version")
  end
end
