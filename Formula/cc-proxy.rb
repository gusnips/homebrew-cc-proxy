class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.21"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.21/cc-proxy-darwin-arm64.tar.gz"
      sha256 "af5e2403c47d667716d68cf35347354cf6604716fe220fe53e7252667a54e052"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.21/cc-proxy-darwin-amd64.tar.gz"
      sha256 "e51812aed75020d0a34db6d1eb09aea9bc56046f066e0d25c946310a483d477f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.21/cc-proxy-linux-arm64.tar.gz"
      sha256 "bc3e4558d95f5e71a4f3eb9f23974b2a422f77b43d94c7407aa597ee6c7a9cb3"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.21/cc-proxy-linux-amd64.tar.gz"
      sha256 "a2b3916989a636e2360d252e9a1a19c5bbc0b4c3b7ab1bed2f0853cc3f77552f"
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
