class NimCli < Formula
  desc "Declarative dotfiles management tool with Terraform-inspired plan/apply workflow"
  homepage "https://github.com/wasilak/nim"
  license "GPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/wasilak/nim/releases/download/v0.26.0/nim-darwin-amd64.zip"
      sha256 "a08f902a6c64e5856d11b01e8cb95839ac662078dbe5751e519cb0d4955c9768"
    end
    on_arm do
      url "https://github.com/wasilak/nim/releases/download/v0.26.0/nim-darwin-arm64.zip"
      sha256 "7b669673aca6e5ee7109249e254f3f7944b073582b3ed6f1ea707ebd89326ec8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wasilak/nim/releases/download/v0.26.0/nim-linux-amd64.zip"
      sha256 "790e8adee0dc4c2254c6e978eadf1a364c762cbf7e0d2b3e36cedbac4a2a274f"
    end
    on_arm do
      url "https://github.com/wasilak/nim/releases/download/v0.26.0/nim-linux-arm64.zip"
      sha256 "ffa82993049a215fc7060cd2c4404fc2a6bfa82b8f8568e05d90a7bc4b406765"
    end
  end

  conflicts_with "nim", because: "both install a 'nim' binary"

  def install
    bin.install Dir["nim-*"].first => "nim"
    generate_completions_from_executable(bin/"nim", "completion")
  end

  def caveats
    <<~EOS
      If you previously had the Nim language installed, add an alias so your
      shell resolves this binary correctly:

        echo 'alias nim="#{opt_bin}/nim"' >> ~/.zshrc && source ~/.zshrc

      (Replace ~/.zshrc with ~/.bashrc or ~/.config/fish/config.fish as needed.)
    EOS
  end

  test do
    system "#{bin}/nim", "--version"
  end
end
