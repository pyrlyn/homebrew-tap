class Rtok < Formula
  desc "Token-reduction CLI for AI coding agents"
  homepage "https://github.com/pyrlyn/rtok"
  version "0.20.1"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/pyrlyn/rtok/releases/download/v#{version}/rtok-v#{version}-macosArm64.tar.gz"
    sha256 "66304183c163271bad8d76dc17d56427a7e2a60e3b58052d70e55d3d0935a852"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/pyrlyn/rtok/releases/download/v#{version}/rtok-v#{version}-linuxX64.tar.gz"
    sha256 "ad24787fe2c03d003a746e59af97bc3746f8b83ec922572791f26bfa9f579484"
  end

  def install
    bin.install "rtok"
    pkgshare.install "plugins", "skills"
  end

  test do
    assert_equal "rtok #{version}", shell_output("#{bin}/rtok --version").strip
    assert_predicate pkgshare/"plugins", :directory?
    assert_predicate pkgshare/"skills", :directory?
  end
end
