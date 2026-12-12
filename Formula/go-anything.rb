class GoAnything < Formula
  desc "Migrate apps to Go one piece at a time, checked against recorded behavior"
  homepage "https://github.com/boracomet/go-anything"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/boracomet/go-anything/releases/download/v0.3.2/go-anything-v0.3.2-darwin-arm64.tar.gz"
      sha256 "418de879fbe471346f17518d0c44f993cbd78118d4c22b0d2b57f55a26494803"
    end
    on_intel do
      url "https://github.com/boracomet/go-anything/releases/download/v0.3.2/go-anything-v0.3.2-darwin-x64.tar.gz"
      sha256 "385d8c47be0306d4d87045f193daf3385a5d2c545e1e872495c8942c02018e92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/boracomet/go-anything/releases/download/v0.3.2/go-anything-v0.3.2-linux-arm64.tar.gz"
      sha256 "fa559a8275e748b63102f7005db88f4549b89a416b5217ff1b272aa995eff51b"
    end
    on_intel do
      url "https://github.com/boracomet/go-anything/releases/download/v0.3.2/go-anything-v0.3.2-linux-x64.tar.gz"
      sha256 "45418486a5b602d66b36da9cd28bc63d13d532869828c609b9c5bd852ab8a00c"
    end
  end

  def install
    bin.install "go-anything"
  end

  test do
    assert_equal "go-anything #{version}", shell_output("#{bin}/go-anything --version").strip
  end
end
