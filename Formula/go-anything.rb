class GoAnything < Formula
  desc "Migrate apps to Go one piece at a time, checked against recorded behavior"
  homepage "https://github.com/boracomet/go-anything"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.0/go-anything-v0.4.0-darwin-arm64.tar.gz"
      sha256 "75e27a1c89c5e10215d23a48b0176d27e903f3d7dd94a1f2012b7a8d91714abf"
    end
    on_intel do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.0/go-anything-v0.4.0-darwin-x64.tar.gz"
      sha256 "ab82c97769de63fbeea3702e51ef023adfbf65cb331831a43fd0cfbe84b2424f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.0/go-anything-v0.4.0-linux-arm64.tar.gz"
      sha256 "08abc837b18f6fff0b0fa6c13d9fd330df0427028a2af6c8dab21346abd35a91"
    end
    on_intel do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.0/go-anything-v0.4.0-linux-x64.tar.gz"
      sha256 "ef2b81f14b78fcb0e67e968a712993c93217fd6a90b6ed7806d03e03b3d38b12"
    end
  end

  def install
    bin.install "go-anything"
  end

  test do
    assert_equal "go-anything #{version}", shell_output("#{bin}/go-anything --version").strip
  end
end
# Updated by .github/workflows/go-anything.yml
