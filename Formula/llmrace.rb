class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.47.0/llmrace-v1.47.0-aarch64-apple-darwin.tar.gz"
  version "1.47.0"
  sha256 "e694fde1d0a128f7a191eac71eba4c86ddda53c8423e303f673614061d067cb4"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.47.0/llmrace-v1.47.0-x86_64-apple-darwin.tar.gz"
    sha256 "e72f6c93ec37446b2e156b8cede71ebda06058a274e0a427a3c48a995b763a59"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.47.0/llmrace-v1.47.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5eb717321f7cd530f7d6ca5887d6ca1f604641068eff4f6b7e9f8552a67b5457"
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
