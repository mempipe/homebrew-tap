cask "mempipe-drive" do
  version "0.2.3"
  sha256 "b578384c8160f1beb8a92c840df772ab01b913c3065680c1f57e3c6cc1732186"

  url "https://github.com/mempipe/mempipe-drive/releases/download/macos-v#{version}/Mempipe-Drive-#{version}-arm64.zip"
  name "Mempipe Drive"
  desc "Sync Mempipe Spaces with Finder"
  homepage "https://mempipe.ai/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MPDrive.app"
end
