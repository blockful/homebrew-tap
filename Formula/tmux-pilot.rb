class TmuxPilot < Formula
  desc "A TUI for managing tmux sessions"
  homepage "https://github.com/blockful/tmux-pilot"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/blockful/tmux-pilot/releases/download/v0.2.0/tmux-pilot_Darwin_arm64.tar.gz"
      sha256 "8476795512b01686c97325e053a8248a27cc89fbcfb83ba2524b7bc86bb28456"
    end
    on_intel do
      url "https://github.com/blockful/tmux-pilot/releases/download/v0.2.0/tmux-pilot_Darwin_x86_64.tar.gz"
      sha256 "2f34badade000ac9bcf68a513e98d77e69dffefce9695b9d61fb7b1d8be42944"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blockful/tmux-pilot/releases/download/v0.2.0/tmux-pilot_Linux_arm64.tar.gz"
      sha256 "3600748ecd101319e5755ba7e48d4f4711e4345b4431d31c8ab86a67e729e211"
    end
    on_intel do
      url "https://github.com/blockful/tmux-pilot/releases/download/v0.2.0/tmux-pilot_Linux_x86_64.tar.gz"
      sha256 "f8ab540a69ea3482729c213ab8146cff3ed52a9019eeb3680d3768ec67e47c98"
    end
  end

  def install
    bin.install "tmux-pilot"
  end

  def caveats
    <<~EOS
      Run `tmux-pilot --setup` to automatically configure the tmux keybinding.
    EOS
  end

  test do
    assert_match "tmux-pilot", shell_output("#{bin}/tmux-pilot --version")
  end
end
