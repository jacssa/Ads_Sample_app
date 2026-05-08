import Foundation
import SwiftUI

/// One post in the feed.
struct Post: Identifiable, Hashable {
    let id = UUID()
    let username: String
    let avatarSymbol: String   // SF Symbol for the avatar bubble
    let location: String?
    let imageGradient: [Color] // stand-in for a real photo
    let caption: String
    let likes: Int
}

/// A row in the feed is either a post or an ad slot. Keeping the ad slot in
/// the same enum (instead of branching at render time) makes it trivial to
/// reorder, A/B test cadence, or swap formats per slot.
enum FeedItem: Identifiable, Hashable {
    case post(Post)
    case ad(AdSlot)

    var id: String {
        switch self {
        case .post(let p): return "post-\(p.id.uuidString)"
        case .ad(let a):   return "ad-\(a.id.uuidString)"
        }
    }
}

/// Description of an ad placement in the feed. The renderer uses
/// `adUnitID` + `format` to ask GAM for an ad. `position` is just for
/// labelling/diagnostics.
struct AdSlot: Identifiable, Hashable {
    let id = UUID()
    let position: Int
    let adUnitID: String
    let format: Format

    enum Format: Hashable {
        case fixedBanner
        case mediumRectangle
        case adaptiveBanner
    }
}
