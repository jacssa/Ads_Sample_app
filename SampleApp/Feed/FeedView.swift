import SwiftUI
import MyLibrary

/// Top-level Instagram-style feed. Posts and ad slots come from
/// `SampleData.feed()` already interleaved; this view is just a renderer.
struct FeedView: View {

    private let items: [FeedItem] = SampleData.feed(adEvery: 2)

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(items) { item in
                        switch item {
                        case .post(let post):
                            PostView(post: post)
                            Divider()
                        case .ad(let slot):
                            AdRowView(slot: slot)
                            Divider()
                        }
                    }
                }
            }
            .navigationTitle("Stagram")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Image(systemName: "camera")
                }
                ToolbarItem(placement: .topBarTrailing) {
                    // Global Ad Inspector entry point — handy when the user
                    // wants to inspect *any* ad request, not a specific slot.
                    Button {
                        GAMAdInspector.present()
                    } label: {
                        Image(systemName: "ladybug")
                    }
                    .accessibilityLabel("Open Ad Inspector")
                }
            }
        }
    }
}

#Preview {
    FeedView()
}
