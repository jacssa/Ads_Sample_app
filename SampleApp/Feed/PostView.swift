import SwiftUI

/// Renders a single Instagram-style post: header, photo, action row, caption.
struct PostView: View {
    let post: Post

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            header
            photo
            actionBar
            captionBlock
        }
    }

    private var header: some View {
        HStack(spacing: 10) {
            Image(systemName: post.avatarSymbol)
                .resizable()
                .scaledToFit()
                .frame(width: 32, height: 32)
                .foregroundStyle(.white)
                .padding(6)
                .background(LinearGradient(colors: post.imageGradient, startPoint: .topLeading, endPoint: .bottomTrailing))
                .clipShape(Circle())
            VStack(alignment: .leading, spacing: 2) {
                Text(post.username).font(.subheadline.bold())
                if let location = post.location {
                    Text(location).font(.caption).foregroundStyle(.secondary)
                }
            }
            Spacer()
            Image(systemName: "ellipsis")
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
    }

    private var photo: some View {
        LinearGradient(colors: post.imageGradient, startPoint: .topLeading, endPoint: .bottomTrailing)
            .aspectRatio(1, contentMode: .fit)
            .overlay(
                Image(systemName: post.avatarSymbol)
                    .resizable().scaledToFit()
                    .padding(60)
                    .foregroundStyle(.white.opacity(0.35))
            )
    }

    private var actionBar: some View {
        HStack(spacing: 18) {
            Image(systemName: "heart")
            Image(systemName: "bubble.right")
            Image(systemName: "paperplane")
            Spacer()
            Image(systemName: "bookmark")
        }
        .font(.title3)
        .padding(.horizontal, 12)
        .padding(.top, 10)
    }

    private var captionBlock: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(post.likes.formatted()) likes").font(.subheadline.bold())
            (Text(post.username).bold() + Text(" ") + Text(post.caption))
                .font(.subheadline)
                .lineLimit(3)
        }
        .padding(.horizontal, 12)
        .padding(.top, 6)
        .padding(.bottom, 14)
    }
}
