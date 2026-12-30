class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.23"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.23/nimon-darwin-arm64.tar.gz"
      sha256 "a39fdf00c8ded8a400d5e563eb11b0fb72ce94234d37328366308cbd6f24924b"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.23/nimon-darwin-amd64.tar.gz"
      sha256 "8d6ba6c49e519606c657e8742aa56a14f9612d1bf3acc3eeed044b3bdf216003"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.23/nimon-linux-arm64.tar.gz"
      sha256 "9505b3880240ccb6dcfc165181f2db92bff8e3521b1c2630064e68e795e4b8d2"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.23/nimon-linux-amd64.tar.gz"
      sha256 "8a0cac68d2a7747f4e5cb3b99a8c7b68e48b80ec62f3982aff5bad9d209e3c16"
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
