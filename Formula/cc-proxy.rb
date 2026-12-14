class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.22"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.22/cc-proxy-darwin-arm64.tar.gz"
      sha256 "f20db3fc544d15701995aaecd4555d50cd0d650224ecc38fd55f51db9f7de986"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.22/cc-proxy-darwin-amd64.tar.gz"
      sha256 "7be463dc563ed71421a06750aff792cdb17089d4fa3e6bea001c54cfc8eee13b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.22/cc-proxy-linux-arm64.tar.gz"
      sha256 "7d18483bc235d406d59aa3437c9107e50fc2a4fb8f100133eed412a60fc1ec7b"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.22/cc-proxy-linux-amd64.tar.gz"
      sha256 "3b20d119823fc41f10eba0f51a8c7736fe39361ff73b5c665f7d5c2aa0d2de0f"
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
