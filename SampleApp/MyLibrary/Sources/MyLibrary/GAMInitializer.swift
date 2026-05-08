#if canImport(UIKit)
import Foundation
import GoogleMobileAds

/// One-shot bootstrapper for the Google Mobile Ads SDK.
///
/// Call ``GAMInitializer/start()`` exactly once during app launch (typically
/// from the `App` struct's `init()`). Subsequent calls are ignored so SwiftUI
/// previews and hot-reload do not re-initialize the SDK.
public enum GAMInitializer {

    // The flag is only mutated from the main thread (App.init / SwiftUI
    // lifecycle); marking it `nonisolated(unsafe)` lets the SDK callback —
    // which is delivered on a background queue — read it without crossing
    // an actor boundary.
    private nonisolated(unsafe) static var didStart = false

    /// Starts the Google Mobile Ads SDK. Subsequent calls are no-ops.
    public static func start() {
        guard !didStart else { return }
        didStart = true

        #if DEBUG
        verifyApplicationIdentifierMatchesPlist()
        #endif

        MobileAds.shared.start { status in
            #if DEBUG
            for (name, adapter) in status.adapterStatusesByClassName {
                print("[GAM] adapter \(name) → state=\(adapter.state.rawValue) desc=\(adapter.description)")
            }
            #endif
        }
    }

    /// Whether ``start()`` has run in this process.
    public static var isStarted: Bool { didStart }

    #if DEBUG
    // The SDK reads `GADApplicationIdentifier` from Info.plist; the Swift
    // constant in `GAMConfig` is documentation-only. If the two drift, the
    // SDK throws a runtime assertion deep inside its init path. Catch it
    // here with a clearer message.
    private static func verifyApplicationIdentifierMatchesPlist() {
        let plistValue = Bundle.main.object(forInfoDictionaryKey: "GADApplicationIdentifier") as? String
        if plistValue == nil {
            print("[GAM] ⚠️ Info.plist is missing GADApplicationIdentifier — set INFOPLIST_KEY_GADApplicationIdentifier in build settings.")
        } else if plistValue != GAMConfig.applicationIdentifier {
            print("""
            [GAM] ⚠️ application identifier drift detected:
                  GAMConfig.applicationIdentifier = \(GAMConfig.applicationIdentifier)
                  Info.plist GADApplicationIdentifier = \(plistValue ?? "nil")
                  Update INFOPLIST_KEY_GADApplicationIdentifier in project.pbxproj to keep them in sync.
            """)
        }
    }
    #endif
}
#endif
