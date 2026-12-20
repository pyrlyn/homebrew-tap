class Rtok < Formula
  desc "Token-reduction CLI for AI coding agents"
  homepage "https://github.com/pyrlyn/rtok"
  version "0.20.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/pyrlyn/rtok/releases/download/v#{version}/rtok-v#{version}-macosArm64.tar.gz"
    sha256 "ffe54aa507d33cf430ee20484451e1d06818ff1097ddffbc4607c906145004ce"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/pyrlyn/rtok/releases/download/v#{version}/rtok-v#{version}-linuxX64.tar.gz"
    sha256 "349dc41fef8d533d384690a0ce5726b729ebb4682abe6ccc700dbaa9bc00a0cf"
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
