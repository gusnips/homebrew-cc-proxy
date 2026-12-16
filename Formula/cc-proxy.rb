class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.24"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.24/cc-proxy-darwin-arm64.tar.gz"
      sha256 "a198abb1f2db647db6294a1387b91832cca1f01f226e0627f5dcdb1db84a500a"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.24/cc-proxy-darwin-amd64.tar.gz"
      sha256 "4e755555ceef41e8d2ae62d5be4681f7d376b229105fd639ccc54c9c23661a8c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.24/cc-proxy-linux-arm64.tar.gz"
      sha256 "4adfdcb277bc855bb2248de127ecb940942ebe788a4ff135dffdb6e3f171e2a9"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.24/cc-proxy-linux-amd64.tar.gz"
      sha256 "1e8d0c90471db0b765a7fcb422ea61ff823e563519d12a0389789765cea5d850"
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
