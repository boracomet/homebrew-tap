class GoAnything < Formula
  desc "Migrate apps to Go one piece at a time, checked against recorded behavior"
  homepage "https://github.com/boracomet/go-anything"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.1/go-anything-v0.4.1-darwin-arm64.tar.gz"
      sha256 "0787b1542d9ec7477eb38e4e502d2e87c2cb1adee0002eaafab310be4e1c721e"
    end
    on_intel do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.1/go-anything-v0.4.1-darwin-x64.tar.gz"
      sha256 "c35ce98d1cf8137fdf0a192df6db6c03a34853d8397fb868590d532adb8fe0cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.1/go-anything-v0.4.1-linux-arm64.tar.gz"
      sha256 "aa06437ab32ab7c4b831ec9476bdca3df514cb665ec658e9a17e380c89f55e81"
    end
    on_intel do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.1/go-anything-v0.4.1-linux-x64.tar.gz"
      sha256 "3516693573da342b16acdf34934e03fba96e7591472c543987923ed572a8de2b"
    end
  end

  def install
    bin.install "go-anything"
  end

  test do
    assert_equal "go-anything #{version}", shell_output("#{bin}/go-anything --version").strip
  end
end
