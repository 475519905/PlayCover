# PlayCover WishHUD

PlayCover WishHUD is a local custom build for Apple Silicon, PlayCover 3.1.0,
and the Chinese Genshin Impact client (`com.miHoYo.Yuanshen`). It embeds a
custom PlayTools framework that displays persistent limited-character and
weapon pull counts at the top of the game window.

## Install and use

1. Keep the stock PlayCover app installed.
2. Never run stock PlayCover and PlayCover WishHUD at the same time.
3. Extract `PlayCover-WishHUD.app.zip` directly into `/Applications` and open
   `PlayCover WishHUD.app`.
4. Launch the existing Chinese Genshin app from its shared application library.
5. Open Wish History once. PlayTools listens to the in-game `WKWebView`
   navigation request and captures the temporary authentication in memory.
6. The HUD refreshes automatically when that WebView opens.
7. Use `Command-Shift-R` to refresh manually.
8. Use `Command-Shift-G` to show or hide the HUD.

Wish records are stored locally in:

```text
~/Library/Containers/io.playcover.PlayCover.WishHUD/WishHUD
```

The temporary `authKey` is kept only in memory and is not written to the
history or settings files.

The HUD is hosted in a transparent high-level UIKit window, so it remains
visible above the wish-history WebView as well as the normal game view. A
sanitized diagnostic log containing only stage names and error codes is written
to `~/Library/Containers/com.miHoYo.Yuanshen/Data/Documents/WishHUD-diagnostic.log`.

## Roll back

Quit PlayCover WishHUD and launch stock PlayCover. Stock PlayCover reinstalls
its bundled PlayTools framework automatically. The custom app and its WishHUD
history can remain on disk or be deleted independently.

## Build

Install Xcode 26.6, Carthage 0.40.0, and SwiftLint 0.65.1, then run:

```bash
Scripts/build-wishhud.sh
```

The signed app is packaged as `build/PlayCover-WishHUD.app.zip`. Packaging is
performed from a temporary non-FileProvider directory so macOS Finder metadata
does not invalidate nested code signatures.
