class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.28"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.28/cc-proxy-darwin-arm64.tar.gz"
      sha256 "d7a120349b4cb5605841d985899375445f2fd4510d6f6ff22fd2f3c6a34c260c"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.28/cc-proxy-darwin-amd64.tar.gz"
      sha256 "7b3c2340718c3229558e0b6a370759e8a5640194e004846ff0d02d0df85add97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.28/cc-proxy-linux-arm64.tar.gz"
      sha256 "44d2ba905effef8d38c61d3828b7d3d9a1a7493d5e40ce40e65d7e76646405b5"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.28/cc-proxy-linux-amd64.tar.gz"
      sha256 "b091a63dd518a1c725c28537865d716b05367f18b0924544cd8c16fae9056d26"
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
