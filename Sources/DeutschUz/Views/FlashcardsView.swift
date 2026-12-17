import SwiftUI

public struct FlashcardsView: View {
    @Environment(AppStore.self) private var store
    @State private var selectedLevel: CEFRLevel? = nil
    @State private var currentIndex = 0
    @State private var isFlipped = false

    public init() {}

    private var deck: [VocabWord] {
        if let level = selectedLevel {
            return SampleData.words.filter { $0.level == level }
        }
        return SampleData.words
    }

    private var currentWord: VocabWord? {
        guard !deck.isEmpty else { return nil }
        return deck[currentIndex % deck.count]
    }

    public var body: some View {
        VStack(spacing: 20) {
            // Level picker
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    levelChip(title: store.t("Hammasi"), isSelected: selectedLevel == nil) {
                        selectedLevel = nil
                        currentIndex = 0
                        isFlipped = false
                    }
                    ForEach(CEFRLevel.allCases) { level in
                        levelChip(title: level.rawValue, isSelected: selectedLevel == level) {
                            selectedLevel = level
                            currentIndex = 0
                            isFlipped = false
                        }
                    }
                }
                .padding(.horizontal)
            }

            if let word = currentWord {
                Spacer()

                // 3D Flip Card
                ZStack {
                    if !isFlipped {
                        cardFront(word)
                    } else {
                        cardBack(word)
                            .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
                    }
                }
                .frame(maxWidth: 420, minHeight: 280, maxHeight: 320)
                .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
                .onTapGesture {
                    withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
                        isFlipped.toggle()
                    }
                }
                .padding(.horizontal)

                Spacer()

                if isFlipped {
                    VStack(spacing: 8) {
                        Text(store.t("Qanchalik yaxshi esladingiz?"))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        HStack(spacing: 10) {
                            srsButton(title: store.t("Qayta"), color: .red, quality: 1, wordID: word.id)
                            srsButton(title: store.t("Qiyin"), color: .orange, quality: 2, wordID: word.id)
                            srsButton(title: store.t("Yaxshi"), color: .blue, quality: 3, wordID: word.id)
                            srsButton(title: store.t("Oson"), color: .green, quality: 4, wordID: word.id)
                        }
                    }
                    .padding(.horizontal)
                } else {
                    Button {
                        withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
                            isFlipped = true
                        }
                    } label: {
                        Text(store.t("Tarjimasini ko‘rish"))
                            .font(.headline)
                            .frame(maxWidth: 320)
                            .padding()
                            .background(Color.blue, in: RoundedRectangle(cornerRadius: 14))
                            .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                }

                Text("\(currentIndex % deck.count + 1) / \(deck.count)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.bottom)
            }
        }
        .navigationTitle(store.t("So‘z yodlash"))
    }

    private func cardFront(_ word: VocabWord) -> some View {
        VStack(spacing: 16) {
            HStack {
                Text(word.level.rawValue)
                    .font(.caption.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(word.level.badgeColor.opacity(0.15), in: Capsule())
                    .foregroundStyle(word.level.badgeColor)
                Spacer()
                SpeakButton(text: word.displayGerman)
            }

            Spacer()

            if let article = word.article {
                ArticleBadge(article: article)
            }
            Text(word.german)
                .font(.largeTitle.bold())
            Text(store.t("Kartochkani bosing"))
                .font(.caption)
                .foregroundStyle(.secondary)

            Spacer()
        }
        .padding(24)
        .background(.background, in: RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.08), radius: 12, y: 4)
    }

    private func cardBack(_ word: VocabWord) -> some View {
        VStack(spacing: 14) {
            HStack {
                Text(word.partOfSpeech.rawValue)
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
                Spacer()
                SpeakButton(text: word.exampleDe, slow: true)
            }

            Spacer()

            Text(store.t(word.uzbek))
                .font(.title.bold())
                .multilineTextAlignment(.center)

            if let plural = word.plural {
                Text("\(store.t("Ko‘plik")): \(plural)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Divider()

            VStack(spacing: 4) {
                Text(word.exampleDe)
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
                Text(store.t(word.exampleUz))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }

            Spacer()
        }
        .padding(24)
        .background(.background, in: RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.08), radius: 12, y: 4)
    }

    private func srsButton(title: String, color: Color, quality: Int, wordID: String) -> some View {
        Button {
            store.reviewWord(wordID, quality: quality)
            withAnimation {
                isFlipped = false
                currentIndex += 1
            }
        } label: {
            Text(title)
                .font(.subheadline.bold())
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(color.opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
                .foregroundStyle(color)
        }
        .buttonStyle(.plain)
    }

    private func levelChip(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.caption.bold())
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.blue : Color.gray.opacity(0.15), in: Capsule())
                .foregroundStyle(isSelected ? .white : .primary)
        }
        .buttonStyle(.plain)
    }
}
