class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.15/nimon-darwin-arm64.tar.gz"
      sha256 "dec5b188adc97199d8040f01f23c212979abad99a2e9bf7919fe5baa1294b7ea"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.15/nimon-darwin-amd64.tar.gz"
      sha256 "805d713d0743839a0cc1fa40826f194cb2b29fe47ef128c26ced905580acd68d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.15/nimon-linux-arm64.tar.gz"
      sha256 "0cd2d62142c6a25c1dd85307bf265a8f69da3596c0aa851a655a08ff0e72f38b"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.15/nimon-linux-amd64.tar.gz"
      sha256 "3bd9e9636b06e2d3eaafe69349b6d865784c312da96d9ced228d4ab3f74c2c27"
    end
  end

  def install
    bin.install "nimon"
    generate_completions_from_executable(bin/"nimon", "completion")
  end

  def caveats
    <<~EOS
      nimon drives a browser you already have, Chromium or Firefox based.
      Install the tools it records with and the Claude Code plugin:
        nimon tools install
        nimon plugin install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nimon version")
  end
end
