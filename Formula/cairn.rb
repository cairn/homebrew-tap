class Cairn < Formula
  desc "Terminal-based coding agent, built by Cairn"
  homepage "https://github.com/cairn/cairn"
  version "0.5.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/cairn/cairn/releases/download/v0.5.4/cairn-code-macos-aarch64"
      sha256 "eb52621254ef0e9231977d1f1193bbf9e6d92139a2f974c847643f5cff9e1edd"
    end
    on_intel do
      url "https://github.com/cairn/cairn/releases/download/v0.5.4/cairn-code-macos-x86_64"
      sha256 "7c332f25a06a675c6fa7754ac49732e9b73099f418765a32a897f1183df7583b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cairn/cairn/releases/download/v0.5.4/cairn-code-linux-aarch64"
      sha256 "c5e6874586fb28b2610d5ee7f5698e64344ec327e20f11820654d0417edcbac9"
    end
    on_intel do
      url "https://github.com/cairn/cairn/releases/download/v0.5.4/cairn-code-linux-x86_64"
      sha256 "a964e26b8c900ef9d2de5f319020f7c726bb93034b071a6ad00bf0824daa07fc"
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
