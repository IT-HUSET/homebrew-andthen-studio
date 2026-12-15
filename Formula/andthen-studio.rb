class AndthenStudio < Formula
  desc "Local companion app for the AndThen spec-driven-development plugin"
  homepage "https://github.com/IT-HUSET/homebrew-andthen-studio"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.5.0/andthen_studio-v0.5.0-macos-arm64.tar.gz"
      sha256 "6fc02b3ed8d395a7ff4478563e3b1f2a7d64865643c93a32303919980ee904ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.5.0/andthen_studio-v0.5.0-linux-arm64.tar.gz"
      sha256 "5c010853a82dbbeea584ff346f5c6b4244ae09619d92ffcb851fc8a768afa774"
    end
    on_intel do
      url "https://github.com/IT-HUSET/homebrew-andthen-studio/releases/download/v0.5.0/andthen_studio-v0.5.0-linux-x64.tar.gz"
      sha256 "793ae97a3f0e1f6c624e31269e521f64f84a64a571e0590f22673a545f73e2fa"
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
