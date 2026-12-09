class Csw < Formula
  desc "Switch between Claude Code and Claude Desktop accounts"
  homepage "https://github.com/mtxr/claude-switch"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mtxr/claude-switch/releases/download/v1.4.0/csw-aarch64-apple-darwin"
      sha256 "2f4b0c1ad2bf490e283e64c9a0d3fe9591a89d975579c9f7b15618c5821ccd3c"
    end
    on_intel do
      url "https://github.com/mtxr/claude-switch/releases/download/v1.4.0/csw-x86_64-apple-darwin"
      sha256 "4026ac1edf7998b0425d13fa755a8c57a87ddada7c018ba683487f9e5e595415"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mtxr/claude-switch/releases/download/v1.4.0/csw-aarch64-unknown-linux-musl"
      sha256 "eeabc54ccbea45d761c30f6a0982714e765d14374008aafd608a21f46e5b5f0e"
    end
    on_intel do
      url "https://github.com/mtxr/claude-switch/releases/download/v1.4.0/csw-x86_64-unknown-linux-musl"
      sha256 "f5d34c5b97ff4c09b01c46fec563f6ba3fedfd77a8419faeb798375150ee7eb2"
    end
  end

  def install
    bin.install Dir["csw-*"].first => "csw"
    chmod 0755, bin/"csw"
    bin.install_symlink "csw" => "claude-switch"
    (bash_completion/"csw").write Utils.safe_popen_read(bin/"csw", "completion", "bash")
    (zsh_completion/"_csw").write Utils.safe_popen_read(bin/"csw", "completion", "zsh")
    (fish_completion/"csw.fish").write Utils.safe_popen_read(bin/"csw", "completion", "fish")
    (man1/"csw.1").write Utils.safe_popen_read(bin/"csw", "man")
  end

  def caveats
    <<~EOS
      To switch profiles per directory, add this to your shell rc:
        eval "$(csw hook zsh)"   # or: eval "$(csw hook bash)"
      The hook also registers shell completions.

      An interactive picker is built in. Install sk or fzf for fuzzy search:
        brew install sk
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/csw --version")
  end
end
