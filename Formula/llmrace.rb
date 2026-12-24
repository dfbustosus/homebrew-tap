class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.55.0/llmrace-v1.55.0-aarch64-apple-darwin.tar.gz"
  version "1.55.0"
  sha256 "a9fbee22424a313e7926df7932fdc1409c6a3fe3342583e57ccb85398994dfe5"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.55.0/llmrace-v1.55.0-x86_64-apple-darwin.tar.gz"
    sha256 "3c6105bdf03da7fd3e7b1b1b370ea580057f3ddfc983080fe2d53ba085d69004"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.55.0/llmrace-v1.55.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a7be90d2ee69b01a838c312241ccbef92d9f7a0cb9a79d6bcc469811db8997f7"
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
