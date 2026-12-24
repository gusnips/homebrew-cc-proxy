class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.30"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.30/cc-proxy-darwin-arm64.tar.gz"
      sha256 "245de74a4ffa469fd6de514d2e78219c7c5389549ec995d387804bc40238f36a"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.30/cc-proxy-darwin-amd64.tar.gz"
      sha256 "72388e8fe4600fcbc6e240b7e543fac85d60ad79d2c89f2b5aef54deaefc73ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.30/cc-proxy-linux-arm64.tar.gz"
      sha256 "291d9a8934b92bcca714ccb479aba5a663baf6ddb1a939f8225a554d9153848a"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.30/cc-proxy-linux-amd64.tar.gz"
      sha256 "09c053aa50fa4bb422cd49ae3997a08d2062a9d47814221eae984f517743b149"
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
