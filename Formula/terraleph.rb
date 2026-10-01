class Terraleph < Formula
  desc "Review and apply Terraform or OpenTofu plans in your terminal"
  homepage "https://github.com/riii111/terraleph"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.2.0/terraleph-aarch64-apple-darwin.tar.gz"
      sha256 "978936d812843f8a57d574c0cb1effe59a6fc3fc61c66b2e1344308427730a16"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.2.0/terraleph-x86_64-apple-darwin.tar.gz"
      sha256 "e82e204d8bfc6cd4a6f898275ae966c374872b73aeb40912a98a8d2ee3c8baf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.2.0/terraleph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1405a0fdc0e87e672d64ebc711f523cbd47c3510f787e14a1bf962d7c96e572"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.2.0/terraleph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d75db5533d8e86a47de4f8cdaed04cb83ce622b8c5e498320c6ce0f8189a61e5"
    end
  end

  def install
    bin.install "terraleph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/terraleph --version")
  end
end
