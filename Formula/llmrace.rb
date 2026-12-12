class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.53.0/llmrace-v1.53.0-aarch64-apple-darwin.tar.gz"
  version "1.53.0"
  sha256 "707fdd39173d5a970d2523faa47787281cfafe2f6a7b4b2340ce61b8076dedd5"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.53.0/llmrace-v1.53.0-x86_64-apple-darwin.tar.gz"
    sha256 "091b27a5a4ffd8f720d131dc632c20e5494071e883537762867da921dc95bee8"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.53.0/llmrace-v1.53.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b9902d70b114b05949c56c00bece0e1404928348eeb22ca423c918cc248e65c0"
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
