class Cairn < Formula
  desc "Terminal-based coding agent, built by Cairn"
  homepage "https://github.com/cairn/cairn"
  version "0.3.10"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/cairn/cairn/releases/download/v0.3.10/cairn-code-macos-aarch64"
      sha256 "765eb2ccc89598dd03af035d31ecfa5d3fe45cdd76cd1cc8a929d505e86c983c"
    end
    on_intel do
      url "https://github.com/cairn/cairn/releases/download/v0.3.10/cairn-code-macos-x86_64"
      sha256 "984d1f56f5ddb26bdd18277fe46c88d0ba384d71905573ee48f1c043207a84d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cairn/cairn/releases/download/v0.3.10/cairn-code-linux-aarch64"
      sha256 "1087f1a8e6a2f5807ead7b4b4bb740fdf9b8be5c0eca1c921f125f855ab08fc1"
    end
    on_intel do
      url "https://github.com/cairn/cairn/releases/download/v0.3.10/cairn-code-linux-x86_64"
      sha256 "c3fd119e01ec1f3d963ccbe2979232bfce32caf3757fee09f109432160614a2f"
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
