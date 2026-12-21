class Kayra < Formula
  desc "Cross-platform developer environment toolbox & maintenance hub in Rust"
  homepage "https://github.com/otuken-labs/kayra"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/otuken-labs/kayra/releases/download/v0.1.0/kayra-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "6cc10d9cd9cdaaf4c41b66fd87b96ed3391e7e90ccb7f709e29fefd2f7ebd57b"
    else
      url "https://github.com/otuken-labs/kayra/releases/download/v0.1.0/kayra-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "4ad688b4daf4e408a69e8bfb563232298a5b472b5bb9d9f6d7362cf96a36f446"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/otuken-labs/kayra/releases/download/v0.1.0/kayra-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5d489ff0812e64484e355669333fafbd4c767751635b1333b12f9802e6f6d88"
    end
  end

  def install
    bin.install "kayra"
  end

  test do
    assert_match "kayra 0.1.0", shell_output("#{bin}/kayra --version")
  end
end
