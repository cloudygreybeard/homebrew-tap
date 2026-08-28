class Kql < Formula
  desc "CLI toolkit for Kusto Query Language (KQL) and Azure Data Explorer"
  homepage "https://github.com/cloudygreybeard/kql"
  version "0.5.0"
  license "Apache-2.0"

    on_macos do
      on_intel do
        url "https://github.com/cloudygreybeard/kql/releases/download/v#{version}/kql_#{version}_darwin_amd64.tar.gz"
        sha256 "37d214d37b155335adaadc3e0d4c23a047b47fe4b9396088324a25310ba3544b"
      end
      on_arm do
        url "https://github.com/cloudygreybeard/kql/releases/download/v#{version}/kql_#{version}_darwin_arm64.tar.gz"
        sha256 "4a163c93770b32d5835ab44a19c1246b62cd8cad080c15827544590476bcec31"
      end
    end
    on_linux do
      on_intel do
        url "https://github.com/cloudygreybeard/kql/releases/download/v#{version}/kql_#{version}_linux_amd64.tar.gz"
        sha256 "6b1743a594fce172c9a4026a2810c283be915038cf8b03d748349f49e6171e53"
      end
      on_arm do
        url "https://github.com/cloudygreybeard/kql/releases/download/v#{version}/kql_#{version}_linux_arm64.tar.gz"
        sha256 "07a180b40b11a0c18892fae8652d4a3ef5b85ddd7887881c2f207a081fd94f55"
      end
    end

  def install
    bin.install "kql"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kql version")
  end
end
