class NimCli < Formula
  desc "Declarative dotfiles management tool with Terraform-inspired plan/apply workflow"
  homepage "https://github.com/wasilak/nim"
  license "GPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/wasilak/nim/releases/download/v0.24.0/nim-darwin-amd64.zip"
      sha256 "154562134e0644e99fc98deaa0e5f929863a82561743ebcba8a9fbcd8c4668c5"
    end
    on_arm do
      url "https://github.com/wasilak/nim/releases/download/v0.24.0/nim-darwin-arm64.zip"
      sha256 "e5459567618a77825ded362a8b1c794df34b1f9b4901c244e503b6e350256011"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wasilak/nim/releases/download/v0.24.0/nim-linux-amd64.zip"
      sha256 "40fea139ccd3fd6ca488b499467255bee1d274b578717d195a3722c35688a1bc"
    end
    on_arm do
      url "https://github.com/wasilak/nim/releases/download/v0.24.0/nim-linux-arm64.zip"
      sha256 "fb6add2055991884d211db9d0097a54dbe3c29205eec5ab8c3063be0089be2de"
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
