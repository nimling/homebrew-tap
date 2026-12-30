class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.20"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.20/nimon-darwin-arm64.tar.gz"
      sha256 "3f17d86197251991709b59b5d2e5425193648ff3c0cad1af07617c6cccd48535"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.20/nimon-darwin-amd64.tar.gz"
      sha256 "2a44665d446464059460423d669e089792527bc5a04d5ce7dade4bb1cc304e80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.20/nimon-linux-arm64.tar.gz"
      sha256 "03f960760ac0cd645b8f5645229121a05d0b66bb75809fae2a6035e4c4315c83"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.20/nimon-linux-amd64.tar.gz"
      sha256 "e16027e68db9746ae24c0e4563d4996853ddd6205ceaf655809482136b105ab7"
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
