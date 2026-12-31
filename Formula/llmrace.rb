class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.60.0/llmrace-v1.60.0-aarch64-apple-darwin.tar.gz"
  version "1.60.0"
  sha256 "491b409c73e14ad40e5be258b4167c6ec6742271f263d1b67202e19929ddae1c"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.60.0/llmrace-v1.60.0-x86_64-apple-darwin.tar.gz"
    sha256 "9019b70874f1ed04bad551dafba6885cebc4bbce86102f31c5c9934c3a3c7279"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.60.0/llmrace-v1.60.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "78f18cba6089a8c84d4e3b5cfd6c84e96cb87d9c9277e79cc6d560cf7dbe3788"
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
