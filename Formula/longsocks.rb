class Longsocks < Formula
  desc "A CLI tool"
  homepage "https://github.com/cloudygreybeard/longsocks"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_darwin_amd64.tar.gz"
      sha256 "5c236c605596e58ad8164a552bded182458d32b27d634ca1e0fc2144b799bc5b"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_darwin_arm64.tar.gz"
      sha256 "bf51090cb0ff0f1a5a897b309c5ade341b9ac06ae482dac395c316758a502ae4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_linux_amd64.tar.gz"
      sha256 "adc52711da25e9f31100456e3b9d9079d600c6a374501f6d058afda50846bb0d"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/longsocks/releases/download/v#{version}/longsocks_#{version}_linux_arm64.tar.gz"
      sha256 "392f3a3e1400939d630f84a71d87936e8f2dffc17b6acf8fda501ae91d0cb89b"
    end
  end

  def install
    bin.install "longsocks"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/longsocks version")
  end
end
