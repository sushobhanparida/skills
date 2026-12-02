# SwiftUI verification with SnapshotTesting

**Untested here**: macOS/Xcode, Swift compilation and iOS simulator are unavailable on this Windows machine. Use package [pointfreeco/swift-snapshot-testing 1.19.7](https://github.com/pointfreeco/swift-snapshot-testing/releases/tag/1.19.7), current release checked 2026-12-02. Add its `SnapshotTesting` product to an iOS XCTest target (exact version):

```swift
// In Package.swift dependencies (or Xcode: Add Package Dependencies, Exact Version):
.package(url: "https://github.com/pointfreeco/swift-snapshot-testing", exact: "1.19.7")
// Test target dependency:
.product(name: "SnapshotTesting", package: "swift-snapshot-testing")
```

Use the production view and theme with deterministic fixture data. This complete test body can be adapted in the app test target:

```swift
import XCTest
import SwiftUI
import SnapshotTesting
@MainActor
final class HabitSnapshots: XCTestCase {
    func testRow() {
        let view = HStack {
            Image(systemName: "drop")
            VStack(alignment: .leading) {
                Text("Drink water").font(.headline)
                Text("A small step, every day").font(.subheadline)
            }
            Spacer()
            Image(systemName: "checkmark.circle")
        }.padding(24).environment(\.colorScheme, .light)
        let host = UIHostingController(rootView: view)
        assertSnapshot(of: host, as: .image(on: .iPhone13), named: "habit-row")
    }
}
```

For the real sheet, host its presenting screen, present `.sheet` through fixture state, and wait for presentation to settle using your UI test/hosting helper; snapshotting sheet content alone omits the native scrim/detent/safe areas. Register actual fonts in the test host. Record the simulator OS, Xcode and package lock version; simulator font/rendering changes can affect pixels.

On macOS run `xcodebuild test -scheme Pulse -destination 'platform=iOS Simulator,name=iPhone 16'` after choosing an installed simulator with `xcrun simctl list devices available`; replace scheme/device with real installed values. First missing baseline normally records and fails: open the images in `__Snapshots__/HabitSnapshots/` beside the test source before accepting them. Subsequent runs compare automatically. Inspect failure attachments in the xcresult/Xcode report and print actual baseline/candidate/diff paths. See [upstream usage](https://github.com/pointfreeco/swift-snapshot-testing#usage). Use recording only for an explicitly reviewed new baseline, never to erase a mismatch.

For every change find the closest existing twin and match device, OS, scale, theme, locale, Dynamic Type, fixture and state. Inspect header style, row height, paddings, radii, orphan wraps, clipped text, invented elements and hierarchy, plus typography, icons, modal scrim and action placement. Open side by side/overlay, trace differences to the rule and existing owner, fix and rerender. Repeat dark mode, enlarged text and filled/error/loading states. Keep a discrepancy log and report PNG paths and specific unverified coverage. Static image tests cannot prove native sheet gestures, focus restoration, spring timing or haptics; record transitions and verify those on simulator/hardware as appropriate.
