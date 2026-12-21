class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.29"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.29/cc-proxy-darwin-arm64.tar.gz"
      sha256 "8777590597fb53060c36a40be0cda9a853c85011c0ec017ce08459e2d47530f0"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.29/cc-proxy-darwin-amd64.tar.gz"
      sha256 "10a27d69c7cc5604763a2f44dc514ea96d814e9ca91f68bb36ca141a31757cd8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.29/cc-proxy-linux-arm64.tar.gz"
      sha256 "5df8fb87e0dcfbc360b5fbad5c44399d5009d4c1cf22779c6982b1be2f979e6d"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.29/cc-proxy-linux-amd64.tar.gz"
      sha256 "6dcd1f696bb970e74f62e132a17dda237896dbd102450d2e656ff15828d2ed36"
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
