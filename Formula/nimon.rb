class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.14/nimon-darwin-arm64.tar.gz"
      sha256 "2713a556e70c9f79dc437d3e5aa82801ffc1d3047562ec2ef8e7c3ec6e1a2e57"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.14/nimon-darwin-amd64.tar.gz"
      sha256 "7471d6fdfeb09de7a71254aaa3101eed06602b651b05f1e239ef6510ee4c85ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.14/nimon-linux-arm64.tar.gz"
      sha256 "90d0a83300c564471b24c386cbf98d4ecc71194897a7019653d66eb7705b5c43"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.14/nimon-linux-amd64.tar.gz"
      sha256 "edd2d8351ba66dde9448d9d29a25a2c8f1f19521f988d51cdcfd11f13bb1793d"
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
