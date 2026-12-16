class Kevin < Formula
  desc "Markdown task runner: headings become commands, code blocks become scripts"
  homepage "https://github.com/mtxr/kevin"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mtxr/kevin/releases/download/v0.4.0/kevin-v0.4.0-aarch64-macos.tar.gz"
      sha256 "15df3d9e8c216ed72630081d51708243009ec79bbf83f429f299c02ad678ac81"
    end
    on_intel do
      url "https://github.com/mtxr/kevin/releases/download/v0.4.0/kevin-v0.4.0-x86_64-macos.tar.gz"
      sha256 "2192a73906f5f5fc9ec6e6e89f608f498b00ec3dd3f8d52ecfc6f9fcf321ecae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mtxr/kevin/releases/download/v0.4.0/kevin-v0.4.0-aarch64-linux.tar.gz"
      sha256 "58a3658c06d9947ad5cb043fbf690bfdb1151dd7101788b294455fe328391b72"
    end
    on_intel do
      url "https://github.com/mtxr/kevin/releases/download/v0.4.0/kevin-v0.4.0-x86_64-linux.tar.gz"
      sha256 "fc2f50f0ee79fe03705558ebbfa6abe467be7ac6fc340c119a385db7ba068337"
    end
  end

  def install
    bin.install "kevin"
    (bash_completion/"kevin").write Utils.safe_popen_read(bin/"kevin", "--completion", "bash")
    (zsh_completion/"_kevin").write Utils.safe_popen_read(bin/"kevin", "--completion", "zsh")
    (fish_completion/"kevin.fish").write Utils.safe_popen_read(bin/"kevin", "--completion", "fish")
  end

  test do
    assert_match "kevin #{version}", shell_output("#{bin}/kevin --version")
    (testpath/"README.md").write <<~MD
      # Demo

      ## > hello
      > Say hello

      ```sh
      echo hello from kevin
      ```
    MD
    assert_match "hello from kevin", shell_output("#{bin}/kevin hello")
  end
end
