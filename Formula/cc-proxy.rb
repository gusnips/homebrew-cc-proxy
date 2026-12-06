class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.19"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.19/cc-proxy-darwin-arm64.tar.gz"
      sha256 "6b65ea3af7281cb40816be08cfe268e6e14b3a88684d415b20a4147178300544"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.19/cc-proxy-darwin-amd64.tar.gz"
      sha256 "077fd4ebff211c76249c42ac4b96f185db478df262126dba7ccee48a7f01d5d4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.19/cc-proxy-linux-arm64.tar.gz"
      sha256 "8931bcb01ccaf830437c8e7467c0bfd9aa0f472d36c9f78be9a0f0cb174f8aa4"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.19/cc-proxy-linux-amd64.tar.gz"
      sha256 "9a88f15a65fd8de4a75daa2f39240eaf80f9af86d802f3f8dff7a823de8fe958"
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
