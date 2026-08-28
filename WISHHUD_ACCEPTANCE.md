# PlayCover WishHUD Acceptance

## Automated

- [x] PlayTools core tests pass.
- [x] SwiftLint reports no violations.
- [x] PlayTools Release XCFramework contains WishHUD and AKInterface.
- [x] PlayCover WishHUD builds with bundle ID `io.playcover.PlayCover.WishHUD`.
- [x] The packaged app has a valid deep ad-hoc signature after extraction.
- [x] The embedded PlayTools framework uses the required deep macOS framework layout.
- [x] The build output does not contain an authenticated wish URL.
- [x] Stock `/Applications/PlayCover.app` remains installed and unchanged.
- [x] The packaged custom app launches as `io.playcover.PlayCover.WishHUD`.
- [x] The shared Chinese Genshin installation exists at the original PlayCover application-library path.

## Runtime

- [ ] `USER CHECK REQUIRED`: Confirm the existing Chinese Genshin 7.0.0 app appears in the custom library.
- [ ] `USER CHECK REQUIRED`: Launch Genshin and confirm existing keymapping works.
- [ ] `USER CHECK REQUIRED`: Confirm persisted values appear before opening Wish History.
- [ ] `USER CHECK REQUIRED`: Open Wish History and confirm automatic refresh.
- [ ] `USER CHECK REQUIRED`: Confirm the HUD refresh button and `Command-Shift-R` refresh.
- [ ] `USER CHECK REQUIRED`: Confirm `Command-Shift-G` toggles the HUD.
- [ ] `USER CHECK REQUIRED`: Confirm the HUD stays centered after resize and full-screen transition.
- [ ] `USER CHECK REQUIRED`: Confirm offline refresh preserves the previous values.
- [ ] `USER CHECK REQUIRED`: Relaunch and confirm saved values return immediately.

These checks require interaction with the user's authenticated game session and
are intentionally not marked as passed by automated build verification.
