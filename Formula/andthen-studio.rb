class AndthenStudio < Formula
  desc "Local companion app for the AndThen spec-driven-development plugin"
  homepage "https://github.com/IT-HUSET/homebrew-andthen-studio"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.0/andthen_studio-v0.4.0-macos-arm64.tar.gz"
      sha256 "11269cb432cac8a12ef5e9b4d0806ee6e4da7f91412be92d4f19cf872e88126d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.0/andthen_studio-v0.4.0-linux-arm64.tar.gz"
      sha256 "9a5a23cf242754262ec03f2c07516ec8f40cc29b4bd4a813894518700221fe12"
    end
    on_intel do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.0/andthen_studio-v0.4.0-linux-x64.tar.gz"
      sha256 "0949e250c14e7f72f978aebbc08baf4a0672997ee58e157e85b8ccc5320c712e"
    end
  end

  def install
    bin.install "andthen_studio"
  end

  test do
    assert_equal "andthen_studio v#{version}", shell_output("#{bin}/andthen_studio --version").strip
  end
end
