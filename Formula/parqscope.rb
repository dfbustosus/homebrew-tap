class Parqscope < Formula
  desc "Visualize, compare, and CI-gate what SQL and dataframe engines actually download from Parquet files over HTTP"
  homepage "https://dfbustosus.github.io/parqscope/"
  version "0.3.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.3.1/parqscope-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "f1108b79462607034c45f154ceff9dce1062962d5d9244b3283d219ce2d58e18"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.3.1/parqscope-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "55b797800c0ab139031de24ced3a0d009af7d3e194472b979ce890a68cba525b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.3.1/parqscope-v0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "832e77fb39fddb6bb9d869f4b57842ee64a195e8985cf79d78a036c49ea92ab4"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.3.1/parqscope-v0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "415cc4740e741768f9c8b4420186ca1d5c5e748477454c49d6a76dd5ae53e818"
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
