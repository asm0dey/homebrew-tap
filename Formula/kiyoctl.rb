class Kiyoctl < Formula
  desc "Control Razer Kiyo Pro and UVC webcam settings from the command-line"
  homepage "https://github.com/asm0dey/kiyoctl"
  url "https://github.com/asm0dey/kiyoctl/releases/download/v0.1.1/kiyoctl-v0.1.1-macos-universal.tar.gz"
  sha256 "881598933dfc67acdedd372b3a9a972e43806ea3379fcc92059ba4a7af1d3f48"
  license "MIT"

  depends_on :macos

  def install
    bin.install "kiyoctl"
    # Absent from tarballs before 0.2.0.
    man1.install Dir["man1/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiyoctl --version")
  end
end
