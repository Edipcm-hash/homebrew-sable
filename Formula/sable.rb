class Sable < Formula
  desc "Post-quantum hybrid file encryption with built-in sender signatures"
  homepage "https://github.com/Edipcm-hash/sable"
  version "2.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Edipcm-hash/sable/releases/download/v2.1.0/sable-v2.1.0-macos-native.zip"
      sha256 "562fc22d2c0d34c15fd8aa807244fd767283d9856a03eedc703333708f5de585"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Edipcm-hash/sable/releases/download/v2.1.0/sable-v2.1.0-linux-x86_64-gnu.zip"
      sha256 "f9467268f5a803b5c3398f89e5bb4a7e05fa476071ae2a3b108cdeb52f1d7183"
    end
  end

  def install
    bin.install "sable"
  end

  test do
    assert_match "2.1.0", shell_output("#{bin}/sable --version")
  end
end
