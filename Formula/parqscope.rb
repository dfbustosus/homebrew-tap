class Parqscope < Formula
  desc "Visualize, compare, and CI-gate what SQL and dataframe engines actually download from Parquet files over HTTP"
  homepage "https://dfbustosus.github.io/parqscope/"
  version "0.1.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.1.0/parqscope-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "b11dc49a166e20d6635dc1650ca45103fad2f89f99a7ddf69fe972479e91760b"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.1.0/parqscope-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "e83cde86013c59004834c1ea73801fa3938aae3330c56e291fe8d33b1ec03ba7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.1.0/parqscope-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a947ac47130148b06983c0f6b702e98f46c34b5cdbaae1d08b8d310c829c95d8"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.1.0/parqscope-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3e250b0f4e3505b31180a0e02b67ee1b199b966011f18cff6b7ff984fd1a7be"
    end
  end

  def install
    bin.install "parqscope"
  end

  def caveats
    <<~EOS
      Try parqscope immediately (no external query engine required):
        parqscope demo --card demo.svg
        parqscope demo --ui
        parqscope doctor
    EOS
  end

  test do
    assert_match "parqscope", shell_output("#{bin}/parqscope --version")
  end
end
