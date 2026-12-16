cask "hearthidea-ade" do
  version "2.9.1"
  sha256 "075c3e1966c1159295e40c1e82fa70ba2fdb984c11d8b12a7d6c7a199aa9c4ee"

  url "https://github.com/botgarten/hearthidea-ade/releases/download/v#{version}/hearthidea-macos-arm64.zip"
  name "HearthIDEA ADE"
  desc "Agentic development environment with sandboxed coding agents"
  homepage "https://botgarten.github.io/hearthidea-ade/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "HearthIDEA ADE.app"

  # The app is ad-hoc signed, not notarized yet: without this, Gatekeeper refuses to
  # open it. The download's SHA-256 is pinned above. Remove once releases are notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/HearthIDEA ADE.app"],
        writable_paths: ["HearthIDEA ADE.app"],
        writable_base:  :appdir
  end

  # ~/Library/Application Support/Hearth and ~/Library/Caches/Hearth are shared with
  # the classic Hearth IDE and are left alone.
  zap trash: [
    "~/Library/Caches/dev.hearth.ide2",
    "~/Library/Preferences/dev.hearth.ide2.plist",
    "~/Library/Saved Application State/dev.hearth.ide2.savedState",
    "~/Library/WebKit/dev.hearth.ide2",
  ]
end
