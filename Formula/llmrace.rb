class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.43.0/llmrace-v1.43.0-aarch64-apple-darwin.tar.gz"
  version "1.43.0"
  sha256 "aa9c7faa38ba6f4ae2f2a570c7e0a8ed6da3331e320e0fe0057f4969c7e89040"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.43.0/llmrace-v1.43.0-x86_64-apple-darwin.tar.gz"
    sha256 "c6416bbb0e6e2ed275a0b5ff57ac87067ed0225779772c71ed5e50535c2cd34b"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.43.0/llmrace-v1.43.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4cdec72e0621c5c8f0f745f5fcb70ed9d89350c5c1fdbebfd72bba048a16585e"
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
