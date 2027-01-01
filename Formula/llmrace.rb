class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.63.0/llmrace-v1.63.0-aarch64-apple-darwin.tar.gz"
  version "1.63.0"
  sha256 "9ee4bae9fef89301a1f3ad6ddaf7afb245a6489c9052f7156d8cb1443b8fe0c7"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.63.0/llmrace-v1.63.0-x86_64-apple-darwin.tar.gz"
    sha256 "004aaf9fb059f412288c01f7211442943bb26f28dbf8777dbf3c0ed421400f53"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.63.0/llmrace-v1.63.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "62083eeceacc3f23473bf7b03ab4765130b8459608853b2fbc26df01c93aac7e"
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
