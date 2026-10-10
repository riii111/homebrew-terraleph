class Terraleph < Formula
  desc "Review and apply Terraform or OpenTofu plans in your terminal"
  homepage "https://github.com/riii111/terraleph"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.1/terraleph-aarch64-apple-darwin.tar.gz"
      sha256 "dd389e8f0489dd86b8c140daf452d188fc7306752b1cce1bb1d5c28845dbe5e6"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.1/terraleph-x86_64-apple-darwin.tar.gz"
      sha256 "a2c2fadade739eae48206f347faff88f1e6883f8838ba2c4fdbead3da631de21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.1/terraleph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3308a8c93a846c207950d4aea5e162c5eed62082428d26efa1ebf7949210f8ef"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.1/terraleph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "adc3b263ca7fabb6ffc2780439106f1354471732a08bb69ede1caff35802357d"
    end
  end

  def install
    bin.install "terraleph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/terraleph --version")
  end
end
