class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.57.0/llmrace-v1.57.0-aarch64-apple-darwin.tar.gz"
  version "1.57.0"
  sha256 "dc969d43e1a5d321009e5a38ec89149d6c91c7bce5b349f0b9cfc3e47ddd1a69"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.57.0/llmrace-v1.57.0-x86_64-apple-darwin.tar.gz"
    sha256 "0d008a7f49977cf716cce01d0ac375d000a19837ed19944055282d6dbee39dee"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.57.0/llmrace-v1.57.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "edcc6488fd200031655e761bb16eaf1272b70e96e1c8f647952ccf2cb7c05997"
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
