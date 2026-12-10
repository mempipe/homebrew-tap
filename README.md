# Mempipe Homebrew tap

Add the tap with `brew tap mempipe/tap`. The first macOS release of Mempipe Sync is in preparation.

## Install after the first release

```sh
brew install --cask mempipe/tap/mempipe-sync
```

Open Mempipe Sync from Applications, sign in, and choose a Space to see it in Finder. The cask targets Apple silicon Macs running macOS Ventura or later.

## Publish a release

1. Build the Release app for Apple silicon with the production service URLs. Sign the app and its embedded File Provider extension with Developer ID, notarize it, and staple the ticket to the app.
2. Set `version` to the app’s release version. From the directory containing the stapled app, create the ZIP and publish it to this repository.

   ```sh
   version=0.1.0
   archive="Mempipe-Sync-${version}-arm64.zip"
   ditto -c -k --keepParent "Mempipe Sync.app" "$archive"
   gh release create "v$version" "$archive" --repo mempipe/homebrew-tap --title "Mempipe Sync $version" --generate-notes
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

4. Commit and push `Casks/mempipe-sync.rb`. On a second Mac, install the cask, open the app, enable the Finder extension if prompted, and sync a Space. Update the release status at the top of this page when the first release is available.
