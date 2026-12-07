class AndthenStudio < Formula
  desc "Local companion app for the AndThen spec-driven-development plugin"
  homepage "https://github.com/IT-HUSET/homebrew-andthen-studio"
  version "0.4.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.2/andthen_studio-v0.4.2-macos-arm64.tar.gz"
      sha256 "dba0b6a8eb33d5110ccc6d87355a572a0a3622e71d50a67829bbc718e3b58936"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.2/andthen_studio-v0.4.2-linux-arm64.tar.gz"
      sha256 "a106512e332b89f201857684a5bc4dd83bfc33ff2570bfdc6721a9c4df9d58c7"
    end
    on_intel do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.2/andthen_studio-v0.4.2-linux-x64.tar.gz"
      sha256 "147dcc77f800a98dca355bc1afbd65140d61e0fa64197d85b609549b5f015b3e"
    end
  end

  def install
    bin.install "andthen_studio"
  end

  test do
    assert_equal "andthen_studio v#{version}", shell_output("#{bin}/andthen_studio --version").strip
  end
end
