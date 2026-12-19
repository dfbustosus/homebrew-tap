class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.54.0/llmrace-v1.54.0-aarch64-apple-darwin.tar.gz"
  version "1.54.0"
  sha256 "19edf080f3b33d6752aa8af8ec1636ce7cf731775e7216a383ce4bedc11ced37"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.54.0/llmrace-v1.54.0-x86_64-apple-darwin.tar.gz"
    sha256 "dee8196fe4b6e45a861293007acf7ed736b39db9030e6244312025f5e432b378"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.54.0/llmrace-v1.54.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "952af8f01f091b85db0e45f4b7baef79204e13698cf33611437963f61e73c90c"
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
