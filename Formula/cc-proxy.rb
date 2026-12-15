class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.23"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.23/cc-proxy-darwin-arm64.tar.gz"
      sha256 "efa7c138fc4333d2cdb124d63ea88950042e031887a90f6fe070c0e4c7ebf3cc"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.23/cc-proxy-darwin-amd64.tar.gz"
      sha256 "fafe9bf67ab7d63124c922cbc868087b94e2ef285f56d7a3144f54a77692a741"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.23/cc-proxy-linux-arm64.tar.gz"
      sha256 "5e1b39ffa79266498d30d621b35c9ebf8cb94b26572c50de9f57bffcf6d6ca18"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.23/cc-proxy-linux-amd64.tar.gz"
      sha256 "b53b54af2c251105c95ab4c5b0decf8c14435ce62d107aad4e0e909b92bbf13f"
    end
  end

  def install
    bin.install "cc-proxy"
  end

  service do
    state_home = ENV.fetch("XDG_STATE_HOME", "#{Dir.home}/.local/state")

    run [opt_bin/"cc-proxy", "start", "--no-monitor"]
    keep_alive true
    environment_variables XDG_STATE_HOME: state_home
    log_path "#{state_home}/cc-proxy/service.log"
    error_log_path "#{state_home}/cc-proxy/service.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cc-proxy --version")
  end
end
