class Terraleph < Formula
  desc "Review and apply Terraform or OpenTofu plans in your terminal"
  homepage "https://github.com/riii111/terraleph"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.1.0/terraleph-aarch64-apple-darwin.tar.gz"
      sha256 "5f32f0431ee9f66f93026061a1836139d1af47cc197a8aa3509fa8ce16216649"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.1.0/terraleph-x86_64-apple-darwin.tar.gz"
      sha256 "166a60f681f883bd75284d7ef7a9177659fd327ff4d6f69a144de027301f4b43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riii111/terraleph/releases/download/v0.1.0/terraleph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4fec6c3aadda7b9abb8abbc96065e808b5acaf4ab855bb4706e958057bc2fde4"
    end
    on_intel do
      url "https://github.com/riii111/terraleph/releases/download/v0.1.0/terraleph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "264fb50a89223970465f6471fe10270a2af3f855a6595f5d6d2a77eb8f716814"
    end
  end

  def install
    bin.install "terraleph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/terraleph --version")
  end
end
