class Airstrings < Formula
  desc "CLI for the AirStrings remote string management platform"
  homepage "https://airstrings.com"
  version "0.25.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.25.0/airstrings-v0.25.0-darwin-arm64.tar.gz"
      sha256 "563cab7c9fc145c26807d0161fb37b89d4f7aafbb25f1822a83c7354a7015cc6"
    else
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.25.0/airstrings-v0.25.0-darwin-amd64.tar.gz"
      sha256 "a7ad1707f9e3adc50b02f3536f3c03c6433f8579541b626c4c269dfa3ca5ae14"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.25.0/airstrings-v0.25.0-linux-arm64.tar.gz"
      sha256 "1ba5dee5a929ade984483f7f3ba03228d59df4aa258b2c5aa8dba68b42eb0f34"
    else
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.25.0/airstrings-v0.25.0-linux-amd64.tar.gz"
      sha256 "6750d7c9634261f7fb9fd1fe6079cdf16b233993582de67659b62974c035ec96"
    end
  end

  def install
    bin.install "airstrings"
    bin.install "airstrings-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/airstrings version")
  end
end
