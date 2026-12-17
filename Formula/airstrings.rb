class Airstrings < Formula
  desc "CLI for the AirStrings remote string management platform"
  homepage "https://airstrings.com"
  version "0.23.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.23.0/airstrings-v0.23.0-darwin-arm64.tar.gz"
      sha256 "e578293f6a39463110019a4b6dbb10a39aedabb471a556634822b3b359586541"
    else
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.23.0/airstrings-v0.23.0-darwin-amd64.tar.gz"
      sha256 "55dd0608f642e31e00fdde74c03c8303a9d466db48e62090b83a444a39d378f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.23.0/airstrings-v0.23.0-linux-arm64.tar.gz"
      sha256 "2f2d567e0554aa592222dafc4ba88ca0bbcdf9d1caac3f9f4ca588aeb513c7a4"
    else
      url "https://github.com/symbionix-sl/homebrew-airstrings/releases/download/v0.23.0/airstrings-v0.23.0-linux-amd64.tar.gz"
      sha256 "cd8265913a257d4a4292cefadd1f005943560039ff737a998e6ffda16c622b97"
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
