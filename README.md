# Mempipe Homebrew tap

Mempipe Sync brings Dropbox-style file sync to your Mempipe Spaces in Finder. The [macOS beta](https://github.com/mempipe/homebrew-tap/releases/latest) is available for Apple silicon. Windows is coming soon.

## Install

```sh
brew trust --cask mempipe/tap/mempipe-sync
brew install --cask mempipe/tap/mempipe-sync
```

Open Mempipe Sync from Applications, sign in, and choose a Space to see it in Finder. The cask targets Apple silicon Macs running macOS Ventura or later.

## Publish a release

1. Build the Release app for Apple silicon with the production service URLs. Sign the app and its embedded File Provider extension with Developer ID, notarize it, and staple the ticket to the app.
2. Set `version` to the app’s release version. From the directory containing the stapled app, create the ZIP once. Record its SHA-256, attach it to a draft release, and publish after verifying the asset digest matches. This repository uses immutable releases.

   ```sh
   version=0.2.0
   archive="Mempipe-Sync-${version}-arm64.zip"
   ditto -c -k --keepParent "Mempipe Sync.app" "$archive"
   shasum -a 256 "$archive"
   gh release create "v$version" --draft "$archive" --repo mempipe/homebrew-tap --title "Mempipe Sync $version" --generate-notes
   gh release view "v$version" --repo mempipe/homebrew-tap --json assets --jq '.assets[].digest'
   # After comparing the digest with the local SHA-256:
   gh release edit "v$version" --repo mempipe/homebrew-tap --draft=false
   ```

3. From a checkout of this tap, with `version` set to the published version, generate the cask using the checksum of the published ZIP.

   ```sh
   (
     set -eu
     archive="Mempipe-Sync-${version}-arm64.zip"
     release_dir=$(mktemp -d)
     trap 'rm -rf "$release_dir"' EXIT
     gh release download "v$version" --repo mempipe/homebrew-tap --pattern "$archive" --dir "$release_dir"
     checksum=$(shasum -a 256 "$release_dir/$archive")
     sed -e "s/@VERSION@/$version/g" -e "s/@SHA256@/${checksum%% *}/g" \
       Casks/mempipe-sync.rb.in > Casks/mempipe-sync.rb
   )
   ```

4. Commit and push `Casks/mempipe-sync.rb`. On a second Mac, install the cask, open the app, enable the Finder extension if prompted, and sync a Space.
