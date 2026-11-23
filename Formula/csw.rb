class Csw < Formula
  desc "Switch between Claude Code and Claude Desktop accounts"
  homepage "https://github.com/mtxr/claude-switch"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mtxr/claude-switch/releases/download/v1.3.1/csw-aarch64-apple-darwin"
      sha256 "c822d8b5d185f56f23974ab46d2b2eaf9aed6accf6ae5314a9767189f71c12c6"
    end
    on_intel do
      url "https://github.com/mtxr/claude-switch/releases/download/v1.3.1/csw-x86_64-apple-darwin"
      sha256 "64d5288ae44665df3f08f0c4cd5aaeca01c6ea1257188fc51506678c3294e753"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mtxr/claude-switch/releases/download/v1.3.1/csw-aarch64-unknown-linux-musl"
      sha256 "388ca5d46924bb6dab1483e29ebc922e1f427a69e9fa12f3a58453fa37277007"
    end
    on_intel do
      url "https://github.com/mtxr/claude-switch/releases/download/v1.3.1/csw-x86_64-unknown-linux-musl"
      sha256 "15b492daaac6d70f25bad5fdef737553a29719eaab04e08145a451431ab5c52e"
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
