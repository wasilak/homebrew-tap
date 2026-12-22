class NimCli < Formula
  desc "Declarative dotfiles management tool with Terraform-inspired plan/apply workflow"
  homepage "https://github.com/wasilak/nim"
  license "GPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/wasilak/nim/releases/download/v0.27.0/nim-darwin-amd64.zip"
      sha256 "b1e8859e8281dd7dd764b347fd94aaae59bb3a68db379589fa8cbd9e97fec610"
    end
    on_arm do
      url "https://github.com/wasilak/nim/releases/download/v0.27.0/nim-darwin-arm64.zip"
      sha256 "997e7da877df0899a063b11bc6460506c624ccbcc4126a2637b2587fcc7699c1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wasilak/nim/releases/download/v0.27.0/nim-linux-amd64.zip"
      sha256 "6f190c2ddce09f879b7f621126a52ccac7b986d666aeb3c34bfc3cf224110a6f"
    end
    on_arm do
      url "https://github.com/wasilak/nim/releases/download/v0.27.0/nim-linux-arm64.zip"
      sha256 "47bc0c512a22340153305de6ae6453c1f975221a163ead93a01afa2dec2bef0a"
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
