class Terraleph < Formula
  desc "Review and apply Terraform or OpenTofu plans in your terminal"
  homepage "https://github.com/riii111/terraleph"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.0/terraleph-aarch64-apple-darwin.tar.gz"
      sha256 "a6f08abdc170f49bc8845cfbfa8f2329b0f0436b213f354b725f070e3b609ba8"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.0/terraleph-x86_64-apple-darwin.tar.gz"
      sha256 "bcbcabb4aa2776cd42ba5efc120aba093a82a5f55583fd78d835eac6866207ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.0/terraleph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d90373006882d7088514ca80d5674852701e93ad4f437059e68a824de3933e8"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.0/terraleph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07a078cb3838326efbfb8bf8401226b46695c60d156ff60b643354156b9ee333"
    end
  end

  def install
    bin.install "terraleph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/terraleph --version")
  end
end
