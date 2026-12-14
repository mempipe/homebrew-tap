cask "mempipe-drive" do
  version "0.2.4"
  sha256 "d69efc6665d50c58c4375fbb7cea12330a4a7df35bfe26ffd0a08b4205a9d2c0"

  url "https://github.com/mempipe/mempipe-drive/releases/download/macos-v#{version}/Mempipe-Drive-#{version}-arm64.zip"
  name "Mempipe Drive"
  desc "Sync Mempipe Spaces with Finder"
  homepage "https://mempipe.ai/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MPDrive.app"
end
