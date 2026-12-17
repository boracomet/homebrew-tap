class GoAnything < Formula
  desc "Migrate apps to Go one piece at a time, checked against recorded behavior"
  homepage "https://github.com/boracomet/go-anything"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.2/go-anything-v0.4.2-darwin-arm64.tar.gz"
      sha256 "b2019e38d5c3dba9e6d6e563ce95e8294bfc23a6f9e62d89c035b72d64ce2fc1"
    end
    on_intel do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.2/go-anything-v0.4.2-darwin-x64.tar.gz"
      sha256 "946d166756bc48b5bdb2f97a25411f986932d919265fa1b3d97b3344a45e366e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.2/go-anything-v0.4.2-linux-arm64.tar.gz"
      sha256 "29af1b3946f43a1dec162520191dc6ce88f66312303c91b6b7d5a7db8a7b380a"
    end
    on_intel do
      url "https://github.com/boracomet/go-anything/releases/download/v0.4.2/go-anything-v0.4.2-linux-x64.tar.gz"
      sha256 "2e4ed4f7452b1ecbde8f571fe641eef35c883143c64933a36cfb40528dbc450d"
    end
  end

  def install
    bin.install "go-anything"
  end

  test do
    assert_equal "go-anything #{version}", shell_output("#{bin}/go-anything --version").strip
  end
end
