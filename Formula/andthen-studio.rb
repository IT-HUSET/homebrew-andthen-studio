class AndthenStudio < Formula
  desc "Local companion app for the AndThen spec-driven-development plugin"
  homepage "https://github.com/IT-HUSET/homebrew-andthen-studio"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.3.0/andthen_studio-v0.3.0-macos-arm64.tar.gz"
      sha256 "081e5820f5342ccbeb1229988ab4f4546a5e15662ecc8fc9821621da43cc45d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.3.0/andthen_studio-v0.3.0-linux-arm64.tar.gz"
      sha256 "379e71c6057d9895598ad6bab4e907621b886a59f7e96c618ba96f98b57e1896"
    end
    on_intel do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.3.0/andthen_studio-v0.3.0-linux-x64.tar.gz"
      sha256 "3894c4ca11fcb751f65bb4bafdd8801f53150ba5eec0c277ef6cbe4bbb4f9b9c"
    end
  end

  def install
    bin.install "andthen_studio"
  end

  test do
    assert_equal "andthen_studio v#{version}", shell_output("#{bin}/andthen_studio --version").strip
  end
end
