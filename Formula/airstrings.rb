class Airstrings < Formula
  desc "CLI for the AirStrings remote string management platform"
  homepage "https://airstrings.com"
  version "0.24.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.24.0/airstrings-v0.24.0-darwin-arm64.tar.gz"
      sha256 "73f93e9a90903f5782c9cae45fc5674533e67a001395600c70777da01bade731"
    else
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.24.0/airstrings-v0.24.0-darwin-amd64.tar.gz"
      sha256 "105a90d1c7ee01e0d44a1346135be44b6bcb9c0b58e0ceeb0684bbe1d6ccdb1c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.24.0/airstrings-v0.24.0-linux-arm64.tar.gz"
      sha256 "a6ecd64a1c6162f44a1766393f044a8154f1f3a31a44764f3e0e649cc02792c0"
    else
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.24.0/airstrings-v0.24.0-linux-amd64.tar.gz"
      sha256 "02fad5f4135e1194ac3e65f7efe082d6b1e4d73a3bee26b826b350e7590f6a50"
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
