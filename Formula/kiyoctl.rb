class Kiyoctl < Formula
  desc "Control Razer Kiyo Pro and UVC webcam settings from the command-line"
  homepage "https://github.com/asm0dey/kiyoctl"
  url "https://github.com/asm0dey/kiyoctl/releases/download/v0.2.0/kiyoctl-v0.2.0-macos-universal.tar.gz"
  sha256 "79a45b4553211a963e1c7f15eac5b8e63e2fb9b3f7e4a783fa174f9d6f33becb"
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
