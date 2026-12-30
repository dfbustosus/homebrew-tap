class Parqscope < Formula
  desc "Visualize, compare, and CI-gate what SQL and dataframe engines actually download from Parquet files over HTTP"
  homepage "https://dfbustosus.github.io/parqscope/"
  version "0.2.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.2/parqscope-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "a439877574af27319e01210c82a4a4c559d65c58dceaf411aef2ad857088dd10"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.2/parqscope-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "8819f36a35c4a9fc5b9c95fa5160a0c40e5d0a6fa4f28c5cc44f5fa371906b36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.2/parqscope-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c70088d76723ff38483026d906ea17b76f3041b3ce07167239764a9624bf94bf"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.2/parqscope-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34f01c982d8ca902d7a2e3c1021b03a775385f54158456bb1d71925898e332a1"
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
