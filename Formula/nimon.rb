class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.19/nimon-darwin-arm64.tar.gz"
      sha256 "c738024fa0597fb4f9da50ab04e6c5e97f440b7dfa8dada2bbf1c743e3a4f43c"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.19/nimon-darwin-amd64.tar.gz"
      sha256 "c7dc5d18c5a654e7698c7aacf1f89e6f2008604b7ad901fff8cd90a277c84a18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.19/nimon-linux-arm64.tar.gz"
      sha256 "02c873e39251d7869c5d95d96dc1be5495d04aa0a593284ee2f473ec4b7b43e2"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.19/nimon-linux-amd64.tar.gz"
      sha256 "84022293f1d228bf549cb6a1286e715383efad4e39213ce8d86955a7a5fee7a0"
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
