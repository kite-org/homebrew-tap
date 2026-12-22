cask "kite" do
  version "0.22.0"
  sha256 "81ddbffe509d2654a1706e3ee17827cec17fabbd42e818012bf738c25ac7ab6e"

  url "https://github.com/kite-org/kite/releases/download/v#{version}/kite-darwin-arm64.dmg"
  name "Kite"
  desc "Kubernetes desktop workspace"
  homepage "https://kitehq.dev/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Kite.app"

  caveats <<~EOS
    Kite Desktop is in beta and is not yet signed with an Apple Developer ID or notarized.
    If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine "#{appdir}/Kite.app"
  EOS
end
