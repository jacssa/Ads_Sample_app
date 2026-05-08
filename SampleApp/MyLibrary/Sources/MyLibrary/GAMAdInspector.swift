#if canImport(UIKit)
import UIKit
import GoogleMobileAds

/// Thin wrapper around `MobileAds.shared.presentAdInspector(...)`.
///
/// Ad Inspector is Google's in-app debug overlay that shows the most recent
/// ad requests, the line items returned, mediation waterfalls, and timings.
/// It is gated to **test devices**; on debug builds the simulator and the
/// running device are auto-registered, so this works out of the box during
/// development.
///
/// Docs: https://developers.google.com/admob/ios/ad-inspector
@MainActor
public enum GAMAdInspector {

    public typealias Completion = @MainActor @Sendable (Error?) -> Void

    /// Presents the Ad Inspector from the foreground key window.
    public static func present(completion: Completion? = nil) {
        guard let presenter = UIApplication.shared.rootViewControllerForAds else {
            completion?(InspectorError.noPresenter)
            return
        }
        present(from: presenter, completion: completion)
    }

    /// Presents the Ad Inspector from an explicit view controller.
    public static func present(from viewController: UIViewController, completion: Completion? = nil) {
        MobileAds.shared.presentAdInspector(from: viewController) { error in
            #if DEBUG
            if let error {
                print("[GAM] Ad Inspector error: \(error.localizedDescription)")
            }
            #endif
            completion?(error)
        }
    }

    public enum InspectorError: LocalizedError {
        case noPresenter
        public var errorDescription: String? {
            switch self {
            case .noPresenter:
                return "Could not find a foreground view controller to present Ad Inspector from."
            }
        }
    }
}
#endif
