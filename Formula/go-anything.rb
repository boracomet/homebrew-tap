class GoAnything < Formula
  desc "Migrate apps to Go one piece at a time, checked against recorded behavior"
  homepage "https://github.com/boracomet/go-anything"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/boracomet/go-anything/releases/download/v0.3.0/go-anything-v0.3.0-darwin-arm64.tar.gz"
      sha256 "3c17b74fecb63ee8e251d633bd9d6a75249af1e6b3c1dc3bf917af74c37ca535"
    end
    on_intel do
      url "https://github.com/boracomet/go-anything/releases/download/v0.3.0/go-anything-v0.3.0-darwin-x64.tar.gz"
      sha256 "2eb50ac33eda0746d4ab4fe1e9720ca268c86aef063de65d43b7232402934ba4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/boracomet/go-anything/releases/download/v0.3.0/go-anything-v0.3.0-linux-arm64.tar.gz"
      sha256 "8b1188ecf9ca316e4c0586dea740273e81a85a1164dbae9c15a6c9a8f9288fcf"
    end
    on_intel do
      url "https://github.com/boracomet/go-anything/releases/download/v0.3.0/go-anything-v0.3.0-linux-x64.tar.gz"
      sha256 "4287fa33ad12bb87253e723cb5a4159f666a36e8ec6ff2b4822e33048a485884"
    end
  end

  def install
    bin.install "go-anything"
  end

  test do
    assert_equal "go-anything #{version}", shell_output("#{bin}/go-anything --version").strip
  end
end
