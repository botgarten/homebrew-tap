cask "denkink" do
  version "0.2.1"
  sha256 "e72158bfef93721cbe00a7e9b081c57e594fd40fae2ac873efbd601e7d5d3de2"

  url "https://github.com/botgarten/denkink/releases/download/v#{version}/Denkink-#{version}-mac-arm64.dmg",
      verified: "github.com/botgarten/denkink/"
  name "Denkink"
  desc "Infinite canvas to think on, alone, with others and with agents"
  homepage "https://denkink.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Denkink.app"

  # The app is ad-hoc signed, not notarized yet: without this, Gatekeeper refuses to
  # open it. The download's SHA-256 is pinned above. Remove once releases are notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Denkink.app"],
        writable_paths: ["Denkink.app"],
        writable_base:  :appdir
  end

  # The drawings are in ~/Library/Application Support/Denkink. They are left alone, even here.
  zap trash: [
    "~/Library/Logs/Denkink.log",
    "~/Library/Preferences/app.denkink.plist",
  ]
end
