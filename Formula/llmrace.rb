class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.49.0/llmrace-v1.49.0-aarch64-apple-darwin.tar.gz"
  version "1.49.0"
  sha256 "e1d3c1150542b65c3d49d995a7427c7df191f61269b8d2775143ce150b0c4fb0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.49.0/llmrace-v1.49.0-x86_64-apple-darwin.tar.gz"
    sha256 "d8743540533f4dc527194e50a3477b6fca356bffe2b9c8b0123306e3e10896b5"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.49.0/llmrace-v1.49.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7d3daf6ec21ec3a9227ac7062d4928f4edc211675bd77ebe70d9da4854b8edce"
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
