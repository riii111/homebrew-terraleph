class Terraleph < Formula
  desc "Review and apply Terraform or OpenTofu plans in your terminal"
  homepage "https://github.com/riii111/terraleph"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.4/terraleph-aarch64-apple-darwin.tar.gz"
      sha256 "dd28b491cd0763bc7306b513efda46dd2ae5f2b6cc26f269bd83d5b550956811"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.4/terraleph-x86_64-apple-darwin.tar.gz"
      sha256 "aeb0e49c06f9ea646c3b5067e3f0e24cbd826da34e28b91e088c030c71309a62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.4/terraleph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "650ed16f8a0cc3e1840f3ea4ef24d93648202dba777b3b21e7f2d488a751e8e5"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.3.4/terraleph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac931358761fa25ebc7cae6ce2dc2acd91307b27e5fa32039854db381e6c011c"
    end
  end

  def install
    bin.install "terraleph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/terraleph --version")
  end
end
