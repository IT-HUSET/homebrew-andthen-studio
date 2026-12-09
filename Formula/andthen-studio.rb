class AndthenStudio < Formula
  desc "Local companion app for the AndThen spec-driven-development plugin"
  homepage "https://github.com/IT-HUSET/homebrew-andthen-studio"
  version "0.4.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.3/andthen_studio-v0.4.3-macos-arm64.tar.gz"
      sha256 "74b229dbe0b026b7731ad2b4590dd0c73709e62b94e2589467a7a620adfe399b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.3/andthen_studio-v0.4.3-linux-arm64.tar.gz"
      sha256 "e09b855770ffbe6cba28f4c754906eb242e04b742458d1cef42c820aeef0cdb6"
    end
    on_intel do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.4.3/andthen_studio-v0.4.3-linux-x64.tar.gz"
      sha256 "73e103ef907f9a03c11fe75f272e1c39e50ec999451d4332b401724efd23a2e9"
    end
  end

  def install
    bin.install "andthen_studio" => "andthen-studio"
    bin.install_symlink "andthen-studio" => "andthen_studio"
  end

  test do
    ["andthen-studio", "andthen_studio"].each do |command|
      assert_equal "andthen-studio v#{version}", shell_output("#{bin}/#{command} --version").strip
    end
  end
end
