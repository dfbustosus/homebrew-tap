class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.56.0/llmrace-v1.56.0-aarch64-apple-darwin.tar.gz"
  version "1.56.0"
  sha256 "2f4218932096df743b85c6622f6fe4440e365fd1bc48c8b05aad6811b34baf5a"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.56.0/llmrace-v1.56.0-x86_64-apple-darwin.tar.gz"
    sha256 "4a7e7bc0dfab2f9bc88464647adc929e618736fa52317844c122ff8e50f1166c"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.56.0/llmrace-v1.56.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ad7a52936ac89a0fbe5783f24cb637dbb2fba1a67fe8bcbcd46c853804446ece"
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
