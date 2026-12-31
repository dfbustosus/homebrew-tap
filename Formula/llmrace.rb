class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.62.0/llmrace-v1.62.0-aarch64-apple-darwin.tar.gz"
  version "1.62.0"
  sha256 "9411b80f0fa5d4322bdab3d06a67468a2d68830e795cf9a5349887a0034e000c"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.62.0/llmrace-v1.62.0-x86_64-apple-darwin.tar.gz"
    sha256 "549f3aebc674ba3d7282b00ba04d7673058acee69911429a5eb566e42f1970d1"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.62.0/llmrace-v1.62.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "cde03cd89a53fa70db957d415dc6335db2319b706d99eac3a2587ece9d9e21a0"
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
