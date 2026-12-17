import SwiftUI

public struct GamesView: View {
    @Environment(AppStore.self) private var store
    @State private var nounIndex = 0
    @State private var feedback: String? = nil
    @State private var score = 0

    public init() {}

    private var nouns: [VocabWord] {
        SampleData.words.filter { $0.article != nil }
    }

    private var currentNoun: VocabWord {
        nouns[nounIndex % nouns.count]
    }

    public var body: some View {
        VStack(spacing: 24) {
            HStack {
                Text(store.t("der · die · das O‘yini"))
                    .font(.title2.bold())
                Spacer()
                Text("\(store.t("Ball")): \(score)")
                    .font(.headline)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.purple.opacity(0.15), in: Capsule())
                    .foregroundStyle(.purple)
            }

            Spacer()

            VStack(spacing: 12) {
                Text(currentNoun.german)
                    .font(.system(size: 38, weight: .bold))
                Text(store.t(currentNoun.uzbek))
                    .font(.title3)
                    .foregroundStyle(.secondary)
                SpeakButton(text: currentNoun.displayGerman)
            }
            .padding(32)
            .frame(maxWidth: 400)
            .background(.background, in: RoundedRectangle(cornerRadius: 24))
            .shadow(color: .black.opacity(0.06), radius: 10, y: 4)

            if let feedback {
                Text(store.t(feedback))
                    .font(.headline)
                    .foregroundStyle(feedback.contains("To‘g‘ri") ? .green : .red)
            }

            HStack(spacing: 14) {
                ForEach(GermanArticle.allCases, id: \.self) { article in
                    Button {
                        checkAnswer(article)
                    } label: {
                        Text(article.rawValue)
                            .font(.title3.bold())
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(article.softBackground, in: RoundedRectangle(cornerRadius: 14))
                            .foregroundStyle(article.color)
                    }
                    .buttonStyle(.plain)
                }
            }
            .frame(maxWidth: 400)

            Spacer()
        }
        .padding()
        .background(Color.gray.opacity(0.06))
        .navigationTitle(store.t("O‘yinlar"))
    }

    private func checkAnswer(_ chosen: GermanArticle) {
        if chosen == currentNoun.article {
            score += 10
            store.addXP(10)
            feedback = "To‘g‘ri! +10 XP"
        } else {
            feedback = "Xato! To‘g‘ri javob: \(currentNoun.displayGerman)"
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
            feedback = nil
            nounIndex += 1
        }
    }
}
