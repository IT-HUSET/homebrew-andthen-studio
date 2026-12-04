class AndthenStudio < Formula
  desc "Local companion app for the AndThen spec-driven-development plugin"
  homepage "https://github.com/IT-HUSET/homebrew-andthen-studio"
  version "0.4.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.1/andthen_studio-v0.4.1-macos-arm64.tar.gz"
      sha256 "2c1eb0d077f5c8b63c92a5af71035ca567ac63ba03308aaa229710b27eaf456c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.1/andthen_studio-v0.4.1-linux-arm64.tar.gz"
      sha256 "65a423e138684b9910261a8dda58b7547193644be214787d119fe4680b816c2a"
    end
    on_intel do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.1/andthen_studio-v0.4.1-linux-x64.tar.gz"
      sha256 "0b96222cb1d5e580cc956600e7ee2cade484acd674b6ca8f96639efdb6dcc8ce"
    end
  end

  def install
    bin.install "andthen_studio"
  end

  test do
    assert_equal "andthen_studio v#{version}", shell_output("#{bin}/andthen_studio --version").strip
  end
end
