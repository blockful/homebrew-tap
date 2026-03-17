class TmuxPilot < Formula
  desc "A TUI for managing tmux sessions"
  homepage "https://github.com/blockful/tmux-pilot"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/blockful/tmux-pilot/releases/download/v0.1.0/tmux-pilot_Darwin_arm64.tar.gz"
      sha256 "af1284ac419e5cd9b6624a50762b8c4aff604c37a5608b99a36dc6700cc0bd81"
    end
    on_intel do
      url "https://github.com/blockful/tmux-pilot/releases/download/v0.1.0/tmux-pilot_Darwin_x86_64.tar.gz"
      sha256 "fe5e4c25aedae7c478f156dabf202c0cff47df899bc594d51053d1337fa08d81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blockful/tmux-pilot/releases/download/v0.1.0/tmux-pilot_Linux_arm64.tar.gz"
      sha256 "4f147b7a13e72280ee30a9080e928b06dbe1f0da819b7de8eb275fe9463158f5"
    end
    on_intel do
      url "https://github.com/blockful/tmux-pilot/releases/download/v0.1.0/tmux-pilot_Linux_x86_64.tar.gz"
      sha256 "7619330d32c9c1f02389bcb36600efe4dde9522aef3fe0e3b59bcbbe79e9425e"
    end
  end

  def install
    bin.install "tmux-pilot"
  end

  test do
    assert_match "tmux-pilot", shell_output("#{bin}/tmux-pilot --version")
  end
end
