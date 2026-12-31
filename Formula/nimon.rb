class Nimon < Formula
  desc "Drive a real browser through a feature or a fix and record it to mp4 or gif"
  homepage "https://github.com/nimling/nimonstrate"
  version "1.0.24"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.24/nimon-darwin-arm64.tar.gz"
      sha256 "c2ad8839e274be5f23aba38876f0ab0448ffc158d43516b437130a05b68e3ef6"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.24/nimon-darwin-amd64.tar.gz"
      sha256 "109d900fba841d01a4f6ee57e326576caca7ae31a972639a2391abdc00b02355"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.24/nimon-linux-arm64.tar.gz"
      sha256 "f5dde6d739cee9c52045dc75414fe93f6cdc714eb8fba982cdf9f6e4f96aa703"
    end
    on_intel do
      url "https://github.com/nimling/nimonstrate/releases/download/v1.0.24/nimon-linux-amd64.tar.gz"
      sha256 "2fd41bad9bda7802de20643b6aa6908a1df3f8a3379bf82b8afa15150c40d311"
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
