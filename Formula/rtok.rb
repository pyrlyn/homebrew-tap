class Rtok < Formula
  desc "Token-reduction CLI for AI coding agents: hooks, MCP server and API proxy with pluggable methods"
  homepage "https://github.com/pyrlyn/rtok"
  # Only prereleases of the Kotlin/Native rtok are published; this pins the latest one.
  version "0.19.0-pre.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pyrlyn/rtok/releases/download/v#{version}/rtok-v#{version}-macosArm64.tar.gz"
      sha256 "9ddd992248f24b12230df46a095be272b0a2132ae94b1d2e375d8f867e6688a2"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pyrlyn/rtok/releases/download/v#{version}/rtok-v#{version}-linuxX64.tar.gz"
      sha256 "76817875f21716ff4d3888bc4c84659b0282cf0a6ccf63a64856668823ecc089"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "rtok"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rtok"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    # The formula is the path users install. Without this block a tarball
    # that does not contain a working `rtok` still audits as a valid formula.
    system bin/"rtok", "--version"
  end
end
