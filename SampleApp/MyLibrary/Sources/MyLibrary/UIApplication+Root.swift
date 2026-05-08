#if canImport(UIKit)
import UIKit

extension UIApplication {
    /// Root view controller of the foreground active scene. Used to satisfy
    /// the `rootViewController` requirement of GAM banner views and as the
    /// presenter for the ad inspector.
    var rootViewControllerForAds: UIViewController? {
        connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first { $0.activationState == .foregroundActive }?
            .windows
            .first { $0.isKeyWindow }?
            .rootViewController
    }
}
#endif
