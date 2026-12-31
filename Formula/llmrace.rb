class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.61.0/llmrace-v1.61.0-aarch64-apple-darwin.tar.gz"
  version "1.61.0"
  sha256 "ef4b5054f515dfe487a103e972b01d14057580a109d89bb91f837c57d18601f1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.61.0/llmrace-v1.61.0-x86_64-apple-darwin.tar.gz"
    sha256 "df0f556c02097c6b86f8f6ec103b1fcff834776f8cd25c91bb429047fa9c8c3c"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.61.0/llmrace-v1.61.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b6c60e48bdc78a3c0edad936ee781027d3845145e77dacb7a63d294ac36a841c"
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
