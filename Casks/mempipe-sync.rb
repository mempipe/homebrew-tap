cask "mempipe-sync" do
  version "0.2.1"
  sha256 "874370b75717331846fbc3794e352b60392dd768b8f506b2623b0186ad6b548f"

  url "https://github.com/mempipe/mempipe-sync/releases/download/macos-v#{version}/Mempipe-Sync-#{version}-arm64.zip"
  name "Mempipe Sync"
  desc "Sync Mempipe Spaces with Finder"
  homepage "https://mempipe.ai/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Mempipe Sync.app"
end
