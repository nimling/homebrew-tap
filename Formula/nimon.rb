class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.13/nimon-darwin-arm64.tar.gz"
      sha256 "19388c3bad2bafc36fd93efb98e3a2c3f7b430a428f586caf70a30d67254fa3e"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.13/nimon-darwin-amd64.tar.gz"
      sha256 "27e7a2841b7053162fe07d027cfa93fa20493da56b28160b068ee352273f4358"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.13/nimon-linux-arm64.tar.gz"
      sha256 "eabe14d96b40d48c6dfa37b617abc91be067ee242500bcf8d6db2447e19fa463"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.13/nimon-linux-amd64.tar.gz"
      sha256 "3a2fdb71f3e097d7df5db122ddc6c0e3018def28602fb1c3da032058cca47dd5"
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
