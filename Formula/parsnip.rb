class Parsnip < Formula
  desc "Local-first memory graph for AI assistants"
  homepage "https://omar16100.github.io/parsnip/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/omar16100/parsnip/releases/download/v0.3.0/parsnip-macos-arm64.tar.gz"
      sha256 "8ae06f4a7c8662cf53adf1bc6b6b75d3e5b91ba4add67f90d5ea90346418feb2"
    end
    on_intel do
      url "https://github.com/omar16100/parsnip/releases/download/v0.3.0/parsnip-macos-amd64.tar.gz"
      sha256 "813795f6e0181d77ded5ee1ad2c9caa7085a8be2117904b1a1ab64d49ab80edc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/omar16100/parsnip/releases/download/v0.3.0/parsnip-linux-amd64.tar.gz"
      sha256 "9382acde9a5d8f7a8a2a48a8c5f5a44ad7d3dca7a582f1dc6802e4e12fafd3f0"
    end
  end

  def install
    bin.install "parsnip"
  end

  test do
    assert_equal "parsnip #{version}", shell_output("#{bin}/parsnip --version").strip
  end
end
