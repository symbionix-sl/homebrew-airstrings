class Airstrings < Formula
  desc "CLI for the AirStrings remote string management platform"
  homepage "https://airstrings.com"
  version "0.25.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.25.1/airstrings-v0.25.1-darwin-arm64.tar.gz"
      sha256 "7a9e785790176d8c47032ea43ba8c6fe75c20e6844eebc005d08c138ed3cebf8"
    else
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.25.1/airstrings-v0.25.1-darwin-amd64.tar.gz"
      sha256 "0965c13de617eee6a63afcecd66aed386c3cba3cd408c2339247cbcc469a08d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.25.1/airstrings-v0.25.1-linux-arm64.tar.gz"
      sha256 "fd2acc83252ff96f174696be207a7a416001b5a0ddeda852d1e85280d24fdadf"
    else
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.25.1/airstrings-v0.25.1-linux-amd64.tar.gz"
      sha256 "c2cb885df8d927bfb9d602db685753cbffc22870db0e23e72f055e77ba47adb9"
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
