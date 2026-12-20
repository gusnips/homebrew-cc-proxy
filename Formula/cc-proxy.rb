class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.25"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.25/cc-proxy-darwin-arm64.tar.gz"
      sha256 "7844d6506a8f8b4ff2e418b16a6d330b7fe526b3dcd0c1259d42d8bc3661708c"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.25/cc-proxy-darwin-amd64.tar.gz"
      sha256 "58fdf480841dd12b24b867136528b837bb87d36fbee88937677eb53fecc7a3ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.25/cc-proxy-linux-arm64.tar.gz"
      sha256 "e0c5be67108fb1bf9d68fbe02918226452237203e5d556b0bf089152d25f6f56"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.25/cc-proxy-linux-amd64.tar.gz"
      sha256 "12dc8b9666bbe638037892e50ffcb518e96c549e6c648142f5c58e5b9933d2c4"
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
