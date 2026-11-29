class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.45.0/llmrace-v1.45.0-aarch64-apple-darwin.tar.gz"
  version "1.45.0"
  sha256 "8178e73741e46b95faac9da2599ab6ac31faa8dedd4f9e1a511a86da1cfa32ba"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.45.0/llmrace-v1.45.0-x86_64-apple-darwin.tar.gz"
    sha256 "2cecb51f9fcf83597370b676a0530947912a732bc38b0638bf08df8552498d10"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.45.0/llmrace-v1.45.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "51ea58be4ded8e3dfaa25f16c3c33a730a70d191958b2a7570367004f880c795"
  end

  def install
    bin.install "bin/llmrace"
  end

  def caveats
    <<~EOS
      Providers are auto-detected from the environment:
      OPENAI_API_KEY, ANTHROPIC_API_KEY, GEMINI_API_KEY, GROQ_API_KEY,
      DEEPSEEK_API_KEY, MISTRAL_API_KEY, TOGETHER_API_KEY, FIREWORKS_API_KEY,
      CEREBRAS_API_KEY, OPENROUTER_API_KEY, or a local Ollama daemon.
    EOS
  end

  test do
    assert_match "llmrace", shell_output("#{bin}/llmrace --version")
  end
end
