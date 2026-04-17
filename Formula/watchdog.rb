class Watchdog < Formula
  desc "Real-time spec-compliance and drift enforcement for AI coding agents"
  homepage "https://github.com/shshalom/watchdog"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shshalom/watchdog/releases/download/v#{version}/watchdog-aarch64-apple-darwin.tar.gz"
      sha256 "5a0bdb38f98580669f53d68c0f470e3f50cd6f48476caca920340727dbb062e1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shshalom/watchdog/releases/download/v#{version}/watchdog-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "986a1b4f0aecb7d765abe5294ca16cb9ea5a228fa406e03f4dba2512bd69a667"
    end
  end

  def install
    bin.install "watchdog"
  end

  def caveats
    <<~EOS
      Next steps:
        cd /path/to/your/project
        watchdog init
        watchdog start

      Optional: set ANTHROPIC_API_KEY to enable the LLM auditor.
      Without it, deterministic rules and the dashboard still work.
    EOS
  end

  test do
    assert_match "watchdog", shell_output("#{bin}/watchdog --help")
  end
end
