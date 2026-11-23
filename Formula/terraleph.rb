class Terraleph < Formula
  desc "Review and apply Terraform or OpenTofu plans in your terminal"
  homepage "https://github.com/riii111/terraleph"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.3/terraleph-aarch64-apple-darwin.tar.gz"
      sha256 "513c343ae17728e71f1f1837d9a9c1008d6554be0fbd87c7dec531fe0e73f347"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.3/terraleph-x86_64-apple-darwin.tar.gz"
      sha256 "fdec8038a6518c66a3363bf45806f19f4775b8eecd7ea753740caadd73782805"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.3/terraleph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49a12eaaa2efefde238f46deee59b4c6e03c9edc2a0cbf1ba28087e0b553e44f"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.3/terraleph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "322eda684904b7ac88eab302385d2fcd9d0124679ef7d6969c0a095e56df9288"
    end
  end

  def install
    bin.install "terraleph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/terraleph --version")
  end
end
