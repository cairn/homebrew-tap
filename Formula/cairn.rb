class Cairn < Formula
  desc "Terminal-based coding agent, built by Cairn"
  homepage "https://github.com/cairn/cairn"
  version "0.3.11"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/cairn/cairn/releases/download/v0.3.11/cairn-code-macos-aarch64"
      sha256 "a178db65116353fd4747fa61122b413b07ec37c642fbc878f58935a21a8cb3c2"
    end
    on_intel do
      url "https://github.com/cairn/cairn/releases/download/v0.3.11/cairn-code-macos-x86_64"
      sha256 "99ab9675557d99661d09412f6346e3d7c954aabfd63b23ad7c020b9290384022"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cairn/cairn/releases/download/v0.3.11/cairn-code-linux-aarch64"
      sha256 "3804bb99299488238eeb66e5fcedcfe0ef189d09c14385b866ab5dd6bd562a5a"
    end
    on_intel do
      url "https://github.com/cairn/cairn/releases/download/v0.3.11/cairn-code-linux-x86_64"
      sha256 "ce8bf042d0cdd3022048aaa06f01c2e6e156b0d22dbe841fa155f496ef4bec5e"
    end
  end

  def install
    asset = Dir["cairn-code-*"].first
    bin.install asset => "cairn"
    # Claim the generic `agent` name too, as a symlink so upgrades keep
    # it pointing at the current binary.
    bin.install_symlink "cairn" => "agent"
  end

  def caveats
    <<~EOS
      Cairn self-updates with `cairn update`. If you installed it with
      Homebrew, prefer `brew upgrade cairn` so Homebrew stays in charge
      of the binary.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cairn --version")
    assert_match version.to_s, shell_output("#{bin}/agent --version")
  end
end
