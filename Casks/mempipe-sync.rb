cask "mempipe-sync" do
  version "0.2.2"
  sha256 "de07aff430965a16d95dcc1eba45a095d0566b28764d8a7eae66312633239a3a"

  url "https://github.com/mempipe/mempipe-sync/releases/download/macos-v#{version}/Mempipe-Sync-#{version}-arm64.zip"
  name "Mempipe Sync"
  desc "Sync Mempipe Spaces with Finder"
  homepage "https://mempipe.ai/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MPSync.app"
end
