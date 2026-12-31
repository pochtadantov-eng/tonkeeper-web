# Tonkeeper iPhone mock

SwiftUI project based on the single wallet screenshot supplied in chat. It has a wallet screen, editable display values, asset details, collection card, trade and browser tabs, and simulated send, receive, swap and staking flows. No blockchain operations are performed.

Open `TonkeeperMock.xcodeproj` in Xcode 15 or newer. Choose an iPhone target and set your own signing team and bundle identifier before installing on a device.

GitHub Actions builds an unsigned iPhone IPA from the `codex/tonkeeper-ios-mock` branch. The workflow lives in `.github/workflows/ios-mock-ipa.yml` when the project is copied to `apps/ios-mock/` in `pochtadantov-eng/tonkeeper-web`. Download the artifact from its workflow run. An unsigned IPA is a build artifact and requires Apple code signing before installation on an iPhone.

The current source is a visual prototype. It is not a verified copy of every screen of the latest Tonkeeper iOS release; completing that requires reference captures for those screens and their transitions.
