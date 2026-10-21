class Terraleph < Formula
  desc "Review and apply Terraform or OpenTofu plans in your terminal"
  homepage "https://github.com/riii111/terraleph"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.2/terraleph-aarch64-apple-darwin.tar.gz"
      sha256 "0f0ae9cb23359d6d526d7d3857700e9b84801778d739ac212b3545388ae47b7e"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.2/terraleph-x86_64-apple-darwin.tar.gz"
      sha256 "1f228aa766058a9f4c8863e9efc19c2858f8d4abbea823d414ff56cf64227649"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.2/terraleph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a67e571e4719233f4cd44e570c7004b860759e3a1497db4d674a1393130ecfa6"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.2/terraleph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6d4a8bdfc226321b5dc03fdd92fcaf52991e91ae818f2d1e0c9114bb7d3aaa7"
    end
  end

  def install
    bin.install "terraleph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/terraleph --version")
  end
end
