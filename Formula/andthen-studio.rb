class AndthenStudio < Formula
  desc "Local companion app for the AndThen spec-driven-development plugin"
  homepage "https://github.com/IT-HUSET/homebrew-andthen-studio"
  version "0.3.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.3.1/andthen_studio-v0.3.1-macos-arm64.tar.gz"
      sha256 "62821b47794cb8426b8d8549c09983505ae40d82c2f4879ef1f2f9103a245996"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.3.1/andthen_studio-v0.3.1-linux-arm64.tar.gz"
      sha256 "1f4a492858459aeecbd8e4fe1ff0676367b3bcf70aaa9ba7de3cd7c12a11f868"
    end
    on_intel do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.3.1/andthen_studio-v0.3.1-linux-x64.tar.gz"
      sha256 "3f9ec2f504efb907b5008564ee06d04730064442c511a327c3dca31a64bdabaa"
    end
  end

  def install
    bin.install "andthen_studio"
  end

  test do
    assert_equal "andthen_studio v#{version}", shell_output("#{bin}/andthen_studio --version").strip
  end
end
