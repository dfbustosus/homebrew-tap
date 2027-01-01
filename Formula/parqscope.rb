class Parqscope < Formula
  desc "See and cut the bytes SQL engines download from Parquet files"
  homepage "https://dfbustosus.github.io/parqscope/"
  version "0.4.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.4.0/parqscope-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "c83902a2964421d11a623091a92b5b6dd6cd9a5f2611dd099d98688f71a17d4d"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.4.0/parqscope-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "0ec08a1ecebfd75fb0c3189dcf28bcaf219fadc3df877912bae320fcf77524f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.4.0/parqscope-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "17f34cff6f9db4cff03c7c6fdc6fa330bdd0f52fa0fd0fae084e320bdc8a6930"
    end
    on_intel do
      url "https://github.com/dfbustosus/parqscope/releases/download/v0.4.0/parqscope-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cb1242e78dc3dc48e2f2772346a6f0562ec0257e5dd9c6c458f8d224166a66dc"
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
