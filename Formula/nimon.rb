class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.16/nimon-darwin-arm64.tar.gz"
      sha256 "7fdfbc0ba30536b8f9bcc21859c9a21f8a5d1d0620eb328a77250f8105bf3f07"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.16/nimon-darwin-amd64.tar.gz"
      sha256 "f54ab2df8637ec05a6e628274787984cffc85bd90358eb1455cdc0d2c58ad158"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.16/nimon-linux-arm64.tar.gz"
      sha256 "2d9c97e32c4b3869ba0206a5f3ab51bbde57665c02a56fde3a59fbd974f0740e"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.16/nimon-linux-amd64.tar.gz"
      sha256 "4576533bbdcc2c1632d1bfececacba141e945bb7d25a3649ef7e3459334530ef"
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
