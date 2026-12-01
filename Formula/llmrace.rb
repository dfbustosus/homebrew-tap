class Llmrace < Formula
  desc "Race LLM providers head-to-head in your terminal: latency, TTFB, tokens/s, p95 and cost"
  homepage "https://github.com/dfbustosus/llmrace"
  url "https://github.com/dfbustosus/llmrace/releases/download/v1.51.0/llmrace-v1.51.0-aarch64-apple-darwin.tar.gz"
  version "1.51.0"
  sha256 "47f9f76863044e0c958e36411cbac845900cfc1534f77b3490315abb50738c72"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.51.0/llmrace-v1.51.0-x86_64-apple-darwin.tar.gz"
    sha256 "ddf70e20dff0f4f70b59c82f25d6e57bfbbb06795ac0f6ce0a8f85a001f0d598"
  end

  on_linux do
    url "https://github.com/dfbustosus/llmrace/releases/download/v1.51.0/llmrace-v1.51.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0cb0951377e09d2fd0635b56f90aaa136e27d778ae0561129f3e2a8370aac17a"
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
