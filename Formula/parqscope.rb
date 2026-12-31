class Parqscope < Formula
  desc "See and cut the bytes SQL engines download from Parquet files"
  homepage "https://dfbustosus.github.io/parqscope/"
  version "0.3.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.3.2/parqscope-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "9854fa35b9a43c7906db62e618aed56055c7e3a379839279ca9cbccfee7f3182"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.3.2/parqscope-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "6ccf7083cb5602c2ceb44b33920292fea05177d7e4d2c76a33f0f10ab481304c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.3.2/parqscope-v0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ee61c79df76060c54e744439ca471b874628400bfbcfd4857170bed9ee6c68ca"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.3.2/parqscope-v0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee93ee2ab5cc0e782dd6f78ede350d5f05e53ace06019bd228405228f72826d8"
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
