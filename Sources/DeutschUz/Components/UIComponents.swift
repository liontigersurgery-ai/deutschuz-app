import SwiftUI

public struct ArticleBadge: View {
    public let article: GermanArticle

    public init(article: GermanArticle) {
        self.article = article
    }

    public var body: some View {
        Text(article.rawValue)
            .font(.caption.bold())
            .foregroundStyle(article.color)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(article.softBackground, in: Capsule())
    }
}

public struct SpeakButton: View {
    public let text: String
    public var slow: Bool = false

    public init(text: String, slow: Bool = false) {
        self.text = text
        self.slow = slow
    }

    public var body: some View {
        Button {
            SpeechService.shared.speakGerman(text, slow: slow)
        } label: {
            Image(systemName: slow ? "tortoise.fill" : "speaker.wave.2.fill")
                .font(.subheadline)
                .foregroundStyle(.blue)
                .padding(8)
                .background(Color.blue.opacity(0.1), in: Circle())
        }
        .buttonStyle(.plain)
        .help(slow ? "Sekin talaffuz" : "Talaffuzni eshitish")
    }
}
