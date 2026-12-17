# Maintained by hand: pyrlyn/ketch no longer generates this cask (its old
# scripts/cask.sh is gone). Only prereleases of the Kotlin port are published;
# this pins the latest one. Take sha256 from the release asset's digest.
cask "ketch" do
  version "0.0.4"
  sha256 "c7bfa11c5cee5f5a9f4e07b775bf216e345f693dc86e5baeee21d78d8eb3982d"

  url "https://github.com/pyrlyn/ketch/releases/download/v#{version}/ketch-v#{version}-aarch64-apple-darwin.tar.gz"
  name "ketch"
  desc "Catch releases straight from GitHub"
  homepage "https://github.com/pyrlyn/ketch"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on arch: :arm64

  # ketch installs itself into ~/.ketch as one of its own packages; Homebrew
  # only delivers the binary that does so. Nothing is linked into the prefix.
  stage_only true

  postflight_steps do
    # The staged binary runs exactly once, to install a copy that ketch
    # downloads and verifies itself. Gatekeeper would refuse the quarantined
    # bootstrap otherwise, as it refuses any command-line binary that is not
    # notarised; install.sh lifts the same attribute.
    # The binary sits in the tarball's one directory, `ketch-<target>/`.
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"], must_succeed: false
    # The steps run with a throwaway HOME and the DSL has no token for the
    # real one, so the shell asks the user database instead: `~user` expands
    # from there, not from HOME. ~/.ketch is the one path under the home
    # directory a step may write, and the only one ketch touches.
    if_path_exists ".ketch/store/ketch", base: :home do
      run "/bin/sh", args:           ["-c", 'eval "r=~$1/.ketch" && KETCH_ROOT="$r" exec "$2"/*/ketch self upgrade',
                                      "ketch", "{{user}}", "{{staged_path}}"],
                     network_access: true,
                     writable_paths: [".ketch"],
                     writable_base:  :home
    end
    unless_path_exists ".ketch/store/ketch", base: :home do
      run "/bin/sh", args:           ["-c", 'eval "r=~$1/.ketch" && KETCH_ROOT="$r" exec "$2"/*/ketch self install',
                                      "ketch", "{{user}}", "{{staged_path}}"],
                     network_access: true,
                     writable_paths: [".ketch"],
                     writable_base:  :home
    end
  end

  uninstall_postflight_steps do
    # Two flags, both because of where this runs. `--keep-packages` removes the
    # ketch package and nothing else: what ketch installed is not Homebrew's to
    # take, and stays until `zap`. `--no-brew` stops ketch calling
    # `brew uninstall --cask ketch` from inside that very command.
    run "/bin/sh", args:           ["-c",
                                    'eval "r=~$1/.ketch" && KETCH_ROOT="$r" ' \
                                    'exec "$r/bin/ketch" self uninstall -y --keep-packages --no-brew',
                                    "ketch", "{{user}}"],
                   must_succeed:   false,
                   writable_paths: [".ketch"],
                   writable_base:  :home
  end

  zap trash: "~/.ketch"

  caveats do
    path_environment_variable "#{Dir.home}/.ketch/bin"
  end

  test do
    # stage_only leaves the bootstrap binary in the tarball directory instead
    # of linking it into the prefix, so the smoke test has to find it there.
    binary = Dir["#{staged_path}/**/ketch"].find { |path| File.file?(path) }
    raise "staged ketch binary not found" if binary.nil?

    system binary, "--version"
  end
end
