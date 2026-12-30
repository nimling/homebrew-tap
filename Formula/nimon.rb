class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.21"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.21/nimon-darwin-arm64.tar.gz"
      sha256 "9ef96932dff4fb0970250a9426a548cb6a619640c251d8622c59ba9531ed8cd9"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.21/nimon-darwin-amd64.tar.gz"
      sha256 "4b285ade064f8198336f8f6696b4aa8476e1402da6c050eb3c9ff2e5de2f71c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.21/nimon-linux-arm64.tar.gz"
      sha256 "63318049182c114af1e9addeafacebeb6edca360d4a62580a33ca2c81fe3e62c"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.21/nimon-linux-amd64.tar.gz"
      sha256 "69db45a71819cf2d391993dd8d44928262c12b18571638bc59dcf6cf52dbb6ae"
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
