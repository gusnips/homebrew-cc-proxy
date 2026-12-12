class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.20"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.20/cc-proxy-darwin-arm64.tar.gz"
      sha256 "60da03f0e75f0018738062c11839700b1e8fc08e908073a2eca45b56d06c7fae"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.20/cc-proxy-darwin-amd64.tar.gz"
      sha256 "8dea108eaf17f1706690f3ec21a19d85bcba68593d2dde98f8c02c9345b3c955"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.20/cc-proxy-linux-arm64.tar.gz"
      sha256 "08d343add1fa232353e0a4c8f1801c9366294974d3c8fad4a3656bc35bcd68d7"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.20/cc-proxy-linux-amd64.tar.gz"
      sha256 "a4c9926270cc3c934395e1eaf2a96a9d5a36981df6bad154e2ef4afeb4dd1fa7"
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
