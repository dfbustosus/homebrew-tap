class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.52.0/llmrace-v1.52.0-aarch64-apple-darwin.tar.gz"
  version "1.52.0"
  sha256 "e38d5f7214667efaceb2fcc9fa4c83d135d83bd679afaf6b5b48818de88823c4"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.52.0/llmrace-v1.52.0-x86_64-apple-darwin.tar.gz"
    sha256 "8ada823e556e6940ec12692ff214644dc0d9c59c149fdd3e42b212bce9f82d2a"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.52.0/llmrace-v1.52.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e656e0c04cb4c7e0b64f227cd579e805edd6cc6d8003035c582482d094d05ca9"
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
