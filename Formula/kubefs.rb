class Kubefs < Formula
  desc "Mount Kubernetes objects as a FUSE filesystem"
  homepage "https://github.com/cloudygreybeard/kubefs"
  version "0.2.0"
  license "Apache-2.0"

    on_macos do
      on_intel do
        url "https://github.com/cloudygreybeard/kubefs/releases/download/v#{version}/kubefs_#{version}_darwin_amd64.tar.gz"
        sha256 "a63c621f45ebdda0c9888bdd7ff09e11cec04d802149dff7fdc5bb6c9f7b49e5"
      end
      on_arm do
        url "https://github.com/cloudygreybeard/kubefs/releases/download/v#{version}/kubefs_#{version}_darwin_arm64.tar.gz"
        sha256 "c7cdefe486bfc5ea7cad9044e5275613d358c0cd7c0295267f3c96f5aed1a442"
      end
    end
    on_linux do
      on_intel do
        url "https://github.com/cloudygreybeard/kubefs/releases/download/v#{version}/kubefs_#{version}_linux_amd64.tar.gz"
        sha256 "7b9e03f5c782423f2c2052baaf594593b5c34bbf049e134c62edcfe607d18d56"
      end
      on_arm do
        url "https://github.com/cloudygreybeard/kubefs/releases/download/v#{version}/kubefs_#{version}_linux_arm64.tar.gz"
        sha256 "26158e0fc1451caf98ac3866b5c3d1debff8db7f66daec2f088b138e2bf75f54"
      end
    end

  def install
    bin.install "kubefs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kubefs version")
  end
end
