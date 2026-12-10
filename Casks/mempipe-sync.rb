cask "mempipe-sync" do
  version "0.2.0"
  sha256 "95bea5994d4a4b1c29b6950627ea6aa56d7b395943a27539a7251a544914c971"

  url "https://github.com/mempipe/homebrew-tap/releases/download/v#{version}/Mempipe-Sync-#{version}-arm64.zip"
  name "Mempipe Sync"
  desc "Sync Mempipe Spaces with Finder"
  homepage "https://mempipe.ai/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Mempipe Sync.app"
end
