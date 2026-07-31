class Spin < Formula
  desc "Randomly pick an item from a list with a spinning text display"
  homepage "https://github.com/cloudygreybeard/spin"
  license "Apache-2.0"
  version "1.0.0"

  on_macos do
    on_intel do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_darwin_amd64.tar.gz"
      sha256 "268a55c4da59184173202ef6b59563caf8c5d8738b95ea1684ea80f0085b0061"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_darwin_arm64.tar.gz"
      sha256 "868ca034933c6b2ed7c8045b7cf55b7daacf94db2ef06743c750dbc9648d46cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_linux_amd64.tar.gz"
      sha256 "7fbdd38b482f58b511637a72720601850e62e4634c3a4dc5076c8e78878954ef"
    end
    on_arm do
      url "https://github.com/cloudygreybeard/spin/releases/download/v#{version}/spin_#{version}_linux_arm64.tar.gz"
      sha256 "1bbd3c387180100587063287a38c087b8249b494401b39793ed56ae8ab74d631"
    end
  end

  def install
    bin.install "spin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spin version")
  end
end
