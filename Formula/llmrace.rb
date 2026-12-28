class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.59.0/llmrace-v1.59.0-aarch64-apple-darwin.tar.gz"
  version "1.59.0"
  sha256 "f05e0309288b805b2fea6aaa81ee34853795e12e535055c1680f0a41c84243fc"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.59.0/llmrace-v1.59.0-x86_64-apple-darwin.tar.gz"
    sha256 "21d63970e081c463b44a06d54e7e95f9a4114f7649c69e9507c58eb42bce6aea"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.59.0/llmrace-v1.59.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5d19c40fcf2103b34aa215719cd768d8828895463711ac73c88a8f34537a503f"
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
