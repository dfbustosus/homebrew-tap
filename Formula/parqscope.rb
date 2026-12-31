class Parqscope < Formula
  desc "Visualize, compare, and CI-gate what SQL and dataframe engines actually download from Parquet files over HTTP"
  homepage "https://dfbustosus.github.io/parqscope/"
  version "0.2.5"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.5/parqscope-v0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "eb9717325d1224bb5fd3477476363ce57a0617ae6262c47d2e71c968501db5b3"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.5/parqscope-v0.2.5-x86_64-apple-darwin.tar.gz"
      sha256 "ca630963be259ad6dcd6e2c2914846e93dec0512f153688b94716a321d1f74cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.5/parqscope-v0.2.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bde85a5db670e4924e888144e7d34b9ae139cb8e71a0f9a0301723a1790fe2f3"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.2.5/parqscope-v0.2.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f8999d8671d0386f0bb5ca0ca30eff81c9135cf71a2bb14de3f801f14e17dcd"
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
