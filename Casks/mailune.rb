# macOS arm64 only. There is no Intel cask and no Intel url.
# Disabled: pyrlyn/mailune is a private repository, so no release asset can be
# downloaded without a GitHub login. The url and checksum below are
# placeholders (the sha256 of the literal "mailune-0.1.0-aarch64"); replace
# both and remove `disable!` once a public DMG exists.
cask "mailune" do
  version "0.1.0"
  sha256 "09706494ca1d4071dee0b568a209423f60c07e9c1e9b7677b0e6f27429cca101"

  url "https://github.com/pyrlyn/mailune/releases/download/v#{version}/Mailune-#{version}-aarch64.dmg"
  name "Mailune"
  desc "Local-first mail client"
  homepage "https://github.com/pyrlyn/mailune"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  disable! date: "2026-12-17", because: "has no public release: the pyrlyn/mailune repository is private"

  depends_on arch: :arm64

  app "Mailune.app"

  zap trash: "~/Library/Application Support/app.mailune.macos"
end
