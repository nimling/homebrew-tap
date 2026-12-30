class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.22/nimon-darwin-arm64.tar.gz"
      sha256 "fa1e706e290bd70d730ac3f1836fac0f32c6fcd3435e23f88cc1536ae90ca4a7"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.22/nimon-darwin-amd64.tar.gz"
      sha256 "4750a901adeb782ba3da822f90a3ecd42ad5da53d2d9ac8b79f6ad4c1e6c7f87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.22/nimon-linux-arm64.tar.gz"
      sha256 "9c6c0397c56025ec1964e77bbd15945d9e6948a3e0ee463f6f2b5d0eccc63b90"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.22/nimon-linux-amd64.tar.gz"
      sha256 "83c77365f9ec6516458deed18cc93fac11c2f6e3a7c6738a16ed85bc984b47b1"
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
