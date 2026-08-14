class Kiyoctl < Formula
  desc "Control Razer Kiyo Pro and UVC webcam settings from the command line"
  homepage "https://github.com/asm0dey/kiyoctl"
  url "https://github.com/asm0dey/kiyoctl/releases/download/v0.1.0/kiyoctl-v0.1.0-macos-universal.tar.gz"
  sha256 "b9526b259a9238d50e7192d334556465b23edcc619d4bad999396c695a8af8f6"
  license "MIT"
  version "0.1.0"

  depends_on :macos

  def install
    bin.install "kiyoctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiyoctl --version")
  end
end
