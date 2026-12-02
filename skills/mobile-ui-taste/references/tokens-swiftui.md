# SwiftUI theme code

Map DESIGN.md roles into the existing token owner first; existing code wins over inferred image values. This small iOS 17+ template is complete, with invented Pulse colours. Bundle Inter fonts with UIAppFonts and confirm their PostScript names; use scalable text styles rather than fixed-size glyphs.

```swift
import SwiftUI

enum Personality: CaseIterable {
    case calm, snappy, playful, nativeIOS, material3
    var ms: [Double] {
        switch self {
        case .calm: [120, 200, 320, 450]
        case .snappy: [80, 140, 220, 300]
        case .playful: [120, 200, 320, 500]
        case .nativeIOS: [100, 180, 300, 500]
        case .material3: [100, 200, 300, 500]
        }
    }
    var spring: Animation {
        switch self {
        case .calm: .spring(response: 2 * .pi / 15, dampingFraction: 1)
        case .snappy: .spring(response: 2 * .pi / 25, dampingFraction: 0.9)
        case .playful: .spring(response: 2 * .pi / 20, dampingFraction: 0.65)
        case .nativeIOS: .smooth // Apple's default perceptual duration is 0.5s
        case .material3: .spring(response: 2 * .pi / sqrt(700), dampingFraction: 0.9)
        }
    }
    func entry(reduced: Bool) -> Animation? {
        if reduced { return nil }
        let curve: (Double, Double, Double, Double)
        switch self {
        case .calm: curve = (0.2, 0, 0, 1)
        case .snappy, .playful: curve = (0.23, 1, 0.32, 1)
        case .nativeIOS: curve = (0.32, 0.72, 0, 1)
        case .material3: curve = (0.1, 0.7, 0.1, 1)
        }
        return .timingCurve(curve.0, curve.1, curve.2, curve.3, duration: ms[2] / 1000)
    }
}
extension Color {
    static func pulseCanvas(_ dark: Bool) -> Color {
        dark ? Color(red: 0.082, green: 0.110, blue: 0.090)
             : Color(red: 0.961, green: 0.965, blue: 0.941)
    }
    static func pulseAccent(_ dark: Bool) -> Color {
        dark ? Color(red: 0.667, green: 0.812, blue: 0.698)
             : Color(red: 0.263, green: 0.408, blue: 0.314)
    }
}
extension Font {
    static let pulseTitle = Font.custom("Inter-SemiBold", size: 24, relativeTo: .title2)
    static let pulseBody = Font.custom("Inter-Regular", size: 14, relativeTo: .body)
}
enum Space { static let small: CGFloat = 8; static let medium: CGFloat = 16; static let large: CGFloat = 24 }
enum Radius { static let control: CGFloat = 12; static let sheet: CGFloat = 20 }

struct PulseTokenDemo: View {
    @Environment(\.colorScheme) private var scheme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var done = false
    var body: some View {
        Button(done ? "Logged" : "Log a habit") {
            withAnimation(reduceMotion ? nil : Personality.snappy.spring) { done.toggle() }
        }
        .font(.pulseTitle).padding(Space.large)
        .foregroundStyle(Color.pulseAccent(scheme == .dark))
        .background(Color.pulseCanvas(scheme == .dark), in: RoundedRectangle(cornerRadius: Radius.control))
    }
}
```

Use semantic `.primary`/`.secondary` or asset-catalog light/dark roles for text and surfaces; add brand roles to Color only when DESIGN.md calls for them. Test both schemes and Dynamic Type. The example's spacing and radii remain roles, not reasons to override native controls.

Mappings follow [research](../research/motion-interaction-notes.md): calm/snappy/playful use explicit legacy response/dampingFraction pairs, not guessed modern duration/bounce equivalence. Native-ios uses system `.sheet`/NavigationStack, `.smooth` for neutral custom motion; `.snappy` and `.bouncy` are distinct Apple presets with default 0.5s duration, not the skill personalities. Material custom sheet compatibility is 400/200 ms open/close; its physical mapping is proposed. Alpha uses timing, never overshooting springs. Reduced motion removes translation/scale/stagger and keeps status; optional opacity 80 ms snappy or 100 ms others. [Apple Animation](https://developer.apple.com/documentation/swiftui/animation) is the API authority.

**Untested here**: Swift compiler, simulator rendering, spring conversion and hardware behavior (Windows). Follow [verification](verify-swiftui.md) on macOS.
