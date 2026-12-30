class Rtok < Formula
  desc "Token-reduction CLI for AI coding agents"
  homepage "https://github.com/pyrlyn/rtok"
  version "0.21.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/pyrlyn/rtok/releases/download/v#{version}/rtok-v#{version}-macosArm64.tar.gz"
    sha256 "2d2583bf95fdb3fb8ad9437b218b8e3baa949ea7c5d705b18aaef0ae4924317f"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/pyrlyn/rtok/releases/download/v#{version}/rtok-v#{version}-linuxX64.tar.gz"
    sha256 "39b8623d6344223057acaa60ab652e1f447d4c88d215a73cde1f34d7e34f1b7e"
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
