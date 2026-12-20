class CcProxy < Formula
  desc "Anthropic-compatible proxy for Claude Code provider backends"
  homepage "https://github.com/gusnips/cc-proxy"
  version "0.4.27"
  license "MIT"

  # sha256 values are taken from the published GitHub Release assets
  # (cc-proxy-<platform>.sha256) every time `version` is bumped.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.27/cc-proxy-darwin-arm64.tar.gz"
      sha256 "d8709c5f2db9aa1f5cd2361c08ad836f173700bf45c3dfc53b863bca7c910498"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.27/cc-proxy-darwin-amd64.tar.gz"
      sha256 "d076d60115acba327485b9fbededb201446523961c933e7e7f596d17150da163"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.27/cc-proxy-linux-arm64.tar.gz"
      sha256 "a68377fd6eb73c56a084f888ce5f282a3ac3abed24801657f9b5f2df0dd9ba96"
    else
      url "https://github.com/gusnips/cc-proxy/releases/download/v0.4.27/cc-proxy-linux-amd64.tar.gz"
      sha256 "f1a6181feb1d63b40fafd5499f234be96959808c064f756c1bd74d7edf92e011"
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
