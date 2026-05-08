import SwiftUI
import MyLibrary

/// Builds a deterministic feed of posts with an ad inserted every
/// `adEvery` posts. Real apps would receive this from a backend; the sample
/// keeps it inline so reviewers can see exactly what's on screen.
enum SampleData {

    static let posts: [Post] = [
        Post(username: "ada.lovelace",
             avatarSymbol: "person.crop.circle.fill",
             location: "London, UK",
             imageGradient: [.purple, .pink],
             caption: "First analytical engine notes — finally indexed.",
             likes: 1_204),
        Post(username: "linus_t",
             avatarSymbol: "tortoise.fill",
             location: "Helsinki",
             imageGradient: [.green, .black],
             caption: "Just a small kernel tweak. Probably nothing.",
             likes: 9_812),
        Post(username: "grace.hopper",
             avatarSymbol: "ant.fill",
             location: "Arlington, VA",
             imageGradient: [.blue, .teal],
             caption: "Found a literal bug. Taping it to the logbook.",
             likes: 3_402),
        Post(username: "katherine.j",
             avatarSymbol: "moon.stars.fill",
             location: "Hampton, VA",
             imageGradient: [.indigo, .black],
             caption: "Trajectory math checks out. Good for launch.",
             likes: 5_677),
        Post(username: "alan.turing",
             avatarSymbol: "key.fill",
             location: "Bletchley",
             imageGradient: [.orange, .red],
             caption: "Code cracked. Tea earned.",
             likes: 7_310),
        Post(username: "margaret.h",
             avatarSymbol: "books.vertical.fill",
             location: "Cambridge, MA",
             imageGradient: [.mint, .blue],
             caption: "Apollo Guidance Computer software, bound and stacked taller than me.",
             likes: 4_211),
        Post(username: "denn.ritchie",
             avatarSymbol: "curlybraces",
             location: "Murray Hill",
             imageGradient: [.gray, .black],
             caption: "Hello, world.",
             likes: 12_999)
    ]

    /// Build the interleaved feed: post, post, ad, post, post, ad, ...
    static func feed(adEvery: Int = 2) -> [FeedItem] {
        var items: [FeedItem] = []
        var adCounter = 0
        for (index, post) in posts.enumerated() {
            items.append(.post(post))
            let isLast = index == posts.count - 1
            if (index + 1) % adEvery == 0 && !isLast {
                let unit = GAMConfig.feedRotation[adCounter % GAMConfig.feedRotation.count]
                let format = format(for: unit)
                items.append(.ad(AdSlot(position: adCounter, adUnitID: unit, format: format)))
                adCounter += 1
            }
        }
        return items
    }

    private static func format(for adUnit: String) -> AdSlot.Format {
        switch adUnit {
        case GAMConfig.AdUnit.fixedBanner:      return .fixedBanner
        case GAMConfig.AdUnit.mediumRectangle:  return .mediumRectangle
        default:                                return .adaptiveBanner
        }
    }
}
