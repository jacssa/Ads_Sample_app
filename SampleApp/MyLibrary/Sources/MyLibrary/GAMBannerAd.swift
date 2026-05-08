#if canImport(UIKit)
import SwiftUI
import UIKit
import GoogleMobileAds

/// SwiftUI wrapper around `AdManagerBannerView` (the GAM-flavoured banner
/// from the Google Mobile Ads SDK).
///
/// Drop this view anywhere in a SwiftUI hierarchy and it will request,
/// render, and refresh a banner for the supplied ad unit id. It owns its own
/// `AdManagerBannerView` instance and a delegate that surfaces the load
/// outcome through the `onLoadResult` closure.
///
/// The view sets `rootViewController` to the foreground key window's root,
/// which is what GAM uses when an ad opens an in-app browser, expands, or
/// presents a click-through interstitial.
public struct GAMBannerAd: UIViewRepresentable {

    public enum Size: Equatable {
        /// 320x50 fixed banner.
        case fixed
        /// 300x250 medium rectangle.
        case mediumRectangle
        /// Adaptive anchored banner sized to the given width in points.
        case adaptive(width: CGFloat)
    }

    public typealias LoadResult = Result<Void, Error>

    let adUnitID: String
    let size: Size
    let onLoadResult: ((LoadResult) -> Void)?

    public init(
        adUnitID: String,
        size: Size = .adaptive(width: UIScreen.main.bounds.width),
        onLoadResult: ((LoadResult) -> Void)? = nil
    ) {
        self.adUnitID = adUnitID
        self.size = size
        self.onLoadResult = onLoadResult
    }

    public func makeCoordinator() -> Coordinator {
        Coordinator(onLoadResult: onLoadResult)
    }

    public func makeUIView(context: Context) -> AdManagerBannerView {
        let banner = AdManagerBannerView(adSize: resolvedAdSize())
        banner.adUnitID = adUnitID
        banner.rootViewController = UIApplication.shared.rootViewControllerForAds
        banner.delegate = context.coordinator
        banner.load(AdManagerRequest())
        return banner
    }

    public func updateUIView(_ uiView: AdManagerBannerView, context: Context) {
        // The banner refreshes itself; nothing to do on SwiftUI updates.
    }

    /// Intrinsic content size hint so SwiftUI gives the row enough room.
    public func sizeThatFits(_ proposal: ProposedViewSize, uiView: AdManagerBannerView, context: Context) -> CGSize? {
        let s = resolvedAdSize().size
        return CGSize(width: s.width, height: s.height)
    }

    private func resolvedAdSize() -> AdSize {
        switch size {
        case .fixed:
            return AdSizeBanner
        case .mediumRectangle:
            return AdSizeMediumRectangle
        case .adaptive(let width):
            return currentOrientationAnchoredAdaptiveBanner(width: width)
        }
    }

    public final class Coordinator: NSObject, BannerViewDelegate {
        private let onLoadResult: ((LoadResult) -> Void)?

        init(onLoadResult: ((LoadResult) -> Void)?) {
            self.onLoadResult = onLoadResult
        }

        public func bannerViewDidReceiveAd(_ bannerView: BannerView) {
            onLoadResult?(.success(()))
        }

        public func bannerView(_ bannerView: BannerView, didFailToReceiveAdWithError error: Error) {
            onLoadResult?(.failure(error))
        }
    }
}
#endif
