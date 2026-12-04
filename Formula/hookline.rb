class Hookline < Formula
  desc "Capture, inspect, and replay webhooks from the terminal"
  homepage "https://github.com/DJJW26/hookline"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/DJJW26/hookline/releases/download/v0.3.0/hookline_darwin_amd64.tar.gz"
      sha256 "84bd7e061d8113816dc1d863946c035f866148e75b90b7351c78426dfa314fde"
    end
    on_arm do
      url "https://github.com/DJJW26/hookline/releases/download/v0.3.0/hookline_darwin_arm64.tar.gz"
      sha256 "42b015ad3cbf2943168e032f7fbd3ab0e99910d64659e0bf432b6cebafb45744"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DJJW26/hookline/releases/download/v0.3.0/hookline_linux_amd64.tar.gz"
      sha256 "0cafed4fa21561ddc46b2f461206169be4b42735f0c18ff4fef22a0d2f3f0023"
    end
    on_arm do
      url "https://github.com/DJJW26/hookline/releases/download/v0.3.0/hookline_linux_arm64.tar.gz"
      sha256 "3a562326835d05b9f5f29299b6974439d43cd6962e460639a2aed0f31e1a2dfd"
    end
  end

  def install
    bin.install "hookline"
  end

  test do
    assert_equal "hookline v#{version}", shell_output("#{bin}/hookline --version").strip
    assert_match "fixture replay", shell_output("#{bin}/hookline fixture replay --help")
  end
end
