class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.18/nimon-darwin-arm64.tar.gz"
      sha256 "0efc3b2216083d7bb0b426a3c2ba21a0ec2fd704e55e8854ad6edc01ce3bb53e"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.18/nimon-darwin-amd64.tar.gz"
      sha256 "39b5ecfd4d4d696d6c66a644b5f4767c8abb0af676fcd9c0b066979a4a744af4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.18/nimon-linux-arm64.tar.gz"
      sha256 "450fd9432c77848b758f7be42ecb904b34f4e97df778206cfa3db9f6f161d0cb"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.18/nimon-linux-amd64.tar.gz"
      sha256 "13a4cd0d918dab69557762db9d158e24b952be18fb8680f582d9aade6a345428"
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
