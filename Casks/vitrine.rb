cask "vitrine" do
  version "0.4.1"
  sha256 "a36e8b15dd9dbbbd385abb62c4fb1051c499ab459ee4c8f79ad5b152a9a7fdb7"

  url "https://github.com/cioufong/vitrine/releases/download/v#{version}/Vitrine-#{version}.zip"
  name "Vitrine"
  desc "Run virtual machines with their windows on your own desktop"
  homepage "https://github.com/cioufong/vitrine"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Vitrine.app"
  binary "#{appdir}/Vitrine.app/Contents/MacOS/vitrinectl"

  # Your VMs are in ~/Library/Application Support/Vitrine, which is left alone on purpose.
  zap trash: [
    "~/Library/Caches/Vitrine",
    "~/Library/Preferences/io.github.cioufong.vitrine.app.plist",
    "~/Library/Preferences/io.github.cioufong.vitrine.plist",
    "~/Library/Saved Application State/io.github.cioufong.vitrine.app.savedState",
  ]

  caveats <<~EOS
    Vitrine is not notarized yet, so macOS blocks its first launch, and that of
    vitrinectl. Open the app once, then click Open Anyway in System Settings >
    Privacy & Security. To allow both from Terminal instead:
      xattr -dr com.apple.quarantine #{appdir}/Vitrine.app

    Windows and x86_64 guests, 3D and VM imports also need:
      brew install qemu swtpm

    Uninstalling keeps your virtual machines, with --zap too. They are in:
      ~/Library/Application Support/Vitrine
  EOS
end
