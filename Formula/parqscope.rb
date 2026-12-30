class Parqscope < Formula
  desc "Visualize, compare, and CI-gate what SQL and dataframe engines actually download from Parquet files over HTTP"
  homepage "https://dfbustosus.github.io/parqscope/"
  version "0.2.3"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.3/parqscope-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "ea77ad47c01a3212b519fdec78d3e4101cd3b0009c1c2e64077026cbcb41e6b2"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.3/parqscope-v0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "d08b1821b62a489d717416b1dedefc35435a3c7237faba49875341834ad5fd58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.3/parqscope-v0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fce10b8b2d77f10e8f166ac69613fb58c94dda5fc11e9193b98fa738a7367f27"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.3/parqscope-v0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fcbbd946d844fccdedc2b822754cfb852f2cf4001a1d182997615c94e5849762"
    end
  end

  def install
    bin.install "parqscope"
  end

  def caveats
    <<~EOS
      Try parqscope immediately (no external query engine required):
        parqscope demo --ui
        parqscope demo --card demo.svg
        parqscope doctor
    EOS
  end

  test do
    assert_match "parqscope", shell_output("#{bin}/parqscope --version")
  end
end
