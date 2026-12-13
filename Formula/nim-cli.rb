class NimCli < Formula
  desc "Declarative dotfiles management tool with Terraform-inspired plan/apply workflow"
  homepage "https://github.com/wasilak/nim"
  license "GPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/wasilak/nim/releases/download/v0.25.0/nim-darwin-amd64.zip"
      sha256 "d963d87e9d7b7da3caeae3e5cba1f4892c4740a3c71d81cc46acef1e14119f8d"
    end
    on_arm do
      url "https://github.com/wasilak/nim/releases/download/v0.25.0/nim-darwin-arm64.zip"
      sha256 "b0b358dbb4e89309b9423075059d3491e939ce67dbf3ae4d0d4fe43ce0e87cf8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wasilak/nim/releases/download/v0.25.0/nim-linux-amd64.zip"
      sha256 "85d98377c87ce4e2569c70de2d1e2951962a069cafd6339ac68d317842f321da"
    end
    on_arm do
      url "https://github.com/wasilak/nim/releases/download/v0.25.0/nim-linux-arm64.zip"
      sha256 "0617b6ade307ea86661b23da4978f58f12d3c6bdddbfdfd10e8654c44eb3b7f5"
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
