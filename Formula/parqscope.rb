class Parqscope < Formula
  desc "Visualize, compare, and CI-gate what SQL and dataframe engines actually download from Parquet files over HTTP"
  homepage "https://dfbustosus.github.io/parqscope/"
  version "0.2.4"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.4/parqscope-v0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "be4127610451c0087e9b16b7f741610fdfd724fffbc86e1215d8d844fa9b08ad"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.4/parqscope-v0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "1cec24ea416a3e14b8c77486ece40b43ae619f2310a37e66f73f7e8fc1814781"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.4/parqscope-v0.2.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6b4f6690be4ffc193bc88ac01bcac63c9393c2f56775b6f83c59983f2ac3a963"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.4/parqscope-v0.2.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "666f0c7c0d8829cc16f3681211f7fc1c25c9eb210bc4e670e46dfe3fb859355f"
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
