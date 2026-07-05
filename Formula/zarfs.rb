class Zarfs < Formula
  desc "Mount archive files as virtual filesystems"
  homepage "https://github.com/cloudygreybeard/zarfs"
  version "0.1.0"
  license "Apache-2.0"

    on_macos do
      on_intel do
        url "https://github.com/cloudygreybeard/zarfs/releases/download/v#{version}/zarfs_#{version}_darwin_amd64.tar.gz"
        sha256 "5a67ceb83fac3cf2fd15b3ffe19080f3c731597a95a6b8474606e048b8884c6c"
      end
      on_arm do
        url "https://github.com/cloudygreybeard/zarfs/releases/download/v#{version}/zarfs_#{version}_darwin_arm64.tar.gz"
        sha256 "a50a69105043aa55954944cfa7da6f929463df995741eb8afe84859eef95e2b8"
      end
    end
    on_linux do
      on_intel do
        url "https://github.com/cloudygreybeard/zarfs/releases/download/v#{version}/zarfs_#{version}_linux_amd64.tar.gz"
        sha256 "207c5b0b47a8f4cbcd6e88dd2770d6a9f9c973a3831da3bc37bc42e4bf8d092a"
      end
      on_arm do
        url "https://github.com/cloudygreybeard/zarfs/releases/download/v#{version}/zarfs_#{version}_linux_arm64.tar.gz"
        sha256 "cf7d15e2a657dcf54e5554c3f52e7634198fd40f046a95ff6d6fb952182ea80f"
      end
    end

  def install
    bin.install "zarfs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zarfs version")
  end
end
