# MyLibrary — GAM module

This package isolates all Google Ad Manager / Google Mobile Ads SDK code
from the rest of the app. The app target depends only on `MyLibrary`; it
does **not** import `GoogleMobileAds` directly. That keeps three things
local to this package:

- the SDK dependency (`GoogleMobileAds` 13.3.0),
- the SwiftUI ↔ UIKit bridge for banner ads,
- the Ad Inspector entry point.

If you ever swap GAM for a different ad stack, this is the only module you
need to rewrite.

---

## Public surface

| Type | What it does |
| --- | --- |
| `GAMConfig` | All ad unit ids and the GAM app id, in one place. |
| `GAMInitializer` | `start()` — calls `MobileAds.shared.start()` exactly once per process. |
| `GAMBannerAd` | SwiftUI `View` wrapping `AdManagerBannerView`. Supports fixed / MREC / adaptive sizes. Reports load result via callback. |
| `GAMAdInspector` | `present(...)` — wraps `MobileAds.shared.presentAdInspector(from:)`. |

`MyLibrary` itself only exposes a `version` constant; everything useful is
under one of the four types above.

---

## Usage from the app

```swift
import SwiftUI
import MyLibrary

@main
struct MyApp: App {
    init() { GAMInitializer.start() }
    var body: some Scene { WindowGroup { ContentView() } }
}

struct AdRow: View {
    var body: some View {
        VStack {
            GAMBannerAd(adUnitID: GAMConfig.AdUnit.adaptiveBanner)
            Button("Inspect") { GAMAdInspector.present() }
        }
    }
}
```

---

## Adding a new ad format

1. Add a case to `GAMBannerAd.Size` and map it in `resolvedAdSize()`.
2. (Optional) add the ad unit string to `GAMConfig.AdUnit` and to
   `feedRotation` if you want the sample feed to rotate it.
3. (For non-banner formats — interstitial, rewarded, native) add a new
   file alongside `GAMBannerAd.swift` with its own SwiftUI wrapper. Keep
   the `import GoogleMobileAds` inside this package.

---

## Why everything is wrapped in `#if canImport(UIKit)`

The package is declared with `.iOS(.v16)` but Swift Package Manager will
still try to compile sources for the host platform (macOS) when indexed
or built standalone. Wrapping the UIKit-using types in
`#if canImport(UIKit)` keeps SourceKit and `swift build` happy on Mac
without affecting the iOS build.
