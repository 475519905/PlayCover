# WishHUD Baseline

- Upstream commit: `a103786e03b7f6257b6b489dfc49ca6712423a2e`
- Branch: `feature/wishhud`
- Host architecture: `arm64`
- Xcode: `26.6`
- Swift: `6.3.3`
- Compatibility pin: `swiftui-cached-async-image` `2.1.1` because upstream `2.1.2` declares visionOS while using tools version 5.6.
- Baseline command: `xcodebuild -project PlayCover.xcodeproj -scheme PlayCover -list`
- Result: passed before WishHUD changes.
