class GeminiGravity < Formula
  desc "Codex-aligned Go host-bridge, Seatbelt PTY pool, and MCP hub for Gemini on macOS"
  homepage "https://zerovane.github.io/gemini-gravity/"
  version "0.4.0"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zerovane/gemini-gravity/releases/download/v0.4.0/gemini-gravity-v0.4.0-darwin-arm64.tar.gz"
      sha256 "0fd544e24b6eb2f6df3965da183ae99fa0b6feaf4c83cb1a58789101852f7ad9"
    else
      url "https://github.com/zerovane/gemini-gravity/releases/download/v0.4.0/gemini-gravity-v0.4.0-darwin-amd64.tar.gz"
      sha256 "5e4f27b120de77011ab807bb4628985c1e41475ec46bf339cb44df8454bf05e1"
    end
  end

  def install
    bin.install "gemini-gravity"
    bin.install_symlink "gemini-gravity" => "ggrav"
    (pkgshare/"skills/gemini-gravity").install "skills/gemini-gravity/SKILL.md"
  end

  service do
    run [opt_bin/"gemini-gravity", "daemon"]
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/"log/gemini-gravity.out.log"
    error_log_path var/"log/gemini-gravity.err.log"
  end

  def caveats
    <<~EOS
      1. Start the background host-bridge daemon:
           brew services start gemini-gravity

      2. Add Local MCP in Gemini for macOS (Settings -> Connectors -> Custom Apps -> Local MCP):
           Name:    gemini-gravity
           Command: #{opt_bin}/gemini-gravity --transport stdio

      3. Import the workflow skill in Gemini for macOS (Settings -> Skills):
           #{opt_pkgshare}/skills/gemini-gravity/SKILL.md

      4. Open the resident local console anytime:
           ggrav ui
    EOS
  end

  test do
    assert_match "gemini-gravity #{version}", shell_output("#{bin}/gemini-gravity version")
  end
end
