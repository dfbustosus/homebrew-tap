class Parqscope < Formula
  desc "Visualize, compare, and CI-gate what SQL and dataframe engines actually download from Parquet files over HTTP"
  homepage "https://dfbustosus.github.io/parqscope/"
  version "0.2.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.1/parqscope-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "2cb33f256c58c4b5f659a5d5709f17cf9cf1c3978a81771f1d1523e53d155157"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.1/parqscope-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "d8ccad630ebbcc3a4a720270b636ae1220106ca1dd4533ea4ee600f683bdfa5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.1/parqscope-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cdff601f282f5d3f22d36ca9f9d7d29e4eebb52940e3f643522bdac65049819d"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.1/parqscope-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0385079ffa88de66cbc6e08f15e984ff47187ed16c34616daa6912712f2364f2"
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
