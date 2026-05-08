import Foundation

/// Central place for all Google Ad Manager (GAM) identifiers used by the
/// sample app. Swap these values to point at a real GAM network when
/// graduating from sample/test ads to production inventory.
///
/// Test units are taken from Google's public list:
/// https://developers.google.com/ad-manager/mobile-ads-sdk/ios/test-ads
public enum GAMConfig {

    /// Value written to the `GADApplicationIdentifier` Info.plist key.
    /// `ca-app-pub-3940256099942544~1458002511` is Google's published
    /// AdMob test app id and is safe to use during development.
    public static let applicationIdentifier = "ca-app-pub-3940256099942544~1458002511" // company id

    /// Test ad unit ids exposed by Google's GAM demo network (21775744923).
    /// Each one is intentionally typed (banner, MREC, ...) so the feed can
    /// rotate sizes without hard-coding strings at the call site.
    public enum AdUnit {
        /// 320x50 fixed banner — `/6499/example/banner`
        public static let fixedBanner = "/6499/example/banner"

        /// Adaptive anchored banner — `/21775744923/example/adaptive-banner`
        public static let adaptiveBanner = "/21775744923/example/adaptive-banner"

        /// 300x250 medium rectangle — `/21775744923/example/medium-rectangle`
        public static let mediumRectangle = "/21775744923/example/medium-rectangle"
    }

    /// Ordered list of ad units the feed cycles through when inserting ads
    /// between posts. Edit this to change the demo experience.
    public static let feedRotation: [String] = [
        AdUnit.adaptiveBanner,
        AdUnit.mediumRectangle,
        AdUnit.fixedBanner
    ]
}
