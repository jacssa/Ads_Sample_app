import SwiftUI
import MyLibrary

/// Renders one ad slot in the feed. The view does three things:
///
/// 1. Asks `GAMBannerAd` (from `MyLibrary`) for an ad and shows it.
/// 2. Tags the row with a "Sponsored" label so it is distinguishable from
///    organic content (App Store / GAM policy requirement).
/// 3. Exposes a per-ad **"Open Ad Inspector"** button. This is the main
///    debugging affordance for the sample app — tap it next to any ad to
///    inspect what just got served.
struct AdRowView: View {
    let slot: AdSlot

    @State private var loadStatus: LoadStatus = .loading

    private enum LoadStatus: Equatable {
        case loading
        case loaded
        case failed(String)
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            adContent
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
            inspectorButton
        }
        .background(Color(.secondarySystemBackground))
        .overlay(
            RoundedRectangle(cornerRadius: 0)
                .stroke(Color(.separator), lineWidth: 0.5)
        )
        .padding(.vertical, 4)
    }

    private var header: some View {
        HStack(spacing: 8) {
            Text("Sponsored")
                .font(.caption.bold())
                .foregroundStyle(.secondary)
            Text("·")
                .foregroundStyle(.tertiary)
            Text(formatLabel)
                .font(.caption)
                .foregroundStyle(.tertiary)
            Spacer()
            statusBadge
        }
        .padding(.horizontal, 12)
        .padding(.top, 10)
    }

    @ViewBuilder
    private var adContent: some View {
        GAMBannerAd(adUnitID: slot.adUnitID, size: bannerSize) { result in
            switch result {
            case .success:        loadStatus = .loaded
            case .failure(let e): loadStatus = .failed(e.localizedDescription)
            }
        }
    }

    private var inspectorButton: some View {
        Button {
            GAMAdInspector.present()
        } label: {
            HStack(spacing: 6) {
                Image(systemName: "magnifyingglass.circle.fill")
                Text("Open Ad Inspector")
            }
            .font(.footnote.bold())
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
        }
        .buttonStyle(.borderless)
        .background(Color(.tertiarySystemBackground))
        .overlay(Rectangle().frame(height: 0.5).foregroundStyle(Color(.separator)), alignment: .top)
    }

    private var statusBadge: some View {
        Group {
            switch loadStatus {
            case .loading:
                Label("loading", systemImage: "hourglass")
                    .foregroundStyle(.secondary)
            case .loaded:
                Label("loaded", systemImage: "checkmark.circle.fill")
                    .foregroundStyle(.green)
            case .failed:
                Label("failed", systemImage: "exclamationmark.triangle.fill")
                    .foregroundStyle(.orange)
            }
        }
        .font(.caption2)
        .labelStyle(.titleAndIcon)
    }

    private var bannerSize: GAMBannerAd.Size {
        switch slot.format {
        case .fixedBanner:      return .fixed
        case .mediumRectangle:  return .mediumRectangle
        case .adaptiveBanner:   return .adaptive(width: UIScreen.main.bounds.width)
        }
    }

    private var formatLabel: String {
        switch slot.format {
        case .fixedBanner:      return "Banner 320×50"
        case .mediumRectangle:  return "MREC 300×250"
        case .adaptiveBanner:   return "Adaptive Banner"
        }
    }
}
