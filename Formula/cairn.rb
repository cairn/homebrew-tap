class Cairn < Formula
  desc "Terminal-based coding agent, built by Cairn"
  homepage "https://github.com/cairn/cairn"
  version "0.3.12"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/cairn/cairn/releases/download/v0.3.12/cairn-code-macos-aarch64"
      sha256 "95852b94a2ba5effda78a3d3e01d72961d8a34550134f6039b00917dd972679e"
    end
    on_intel do
      url "https://github.com/cairn/cairn/releases/download/v0.3.12/cairn-code-macos-x86_64"
      sha256 "be5f8c9a868f2a864eb2af4646a5feba67424474667be219adcbf78444865462"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cairn/cairn/releases/download/v0.3.12/cairn-code-linux-aarch64"
      sha256 "63a10d4ac58250b8b59f2437f2437fbeb1216cd5b8644ed622c38d795a1649d2"
    end
    on_intel do
      url "https://github.com/cairn/cairn/releases/download/v0.3.12/cairn-code-linux-x86_64"
      sha256 "efc989b04e5870a2a45cada7e0e53063128a9b22737ba6f603f30f957dd2ed5c"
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
