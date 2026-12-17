import SwiftUI

public struct DictionaryView: View {
    @Environment(AppStore.self) private var store
    @State private var query = ""
    @State private var selectedLevel: CEFRLevel? = nil
    @State private var onlyFavorites = false

    public init() {}

    private var filteredWords: [VocabWord] {
        SampleData.words.filter { word in
            if onlyFavorites && !store.isFavorite(word.id) { return false }
            if let level = selectedLevel, word.level != level { return false }
            if query.trimmingCharacters(in: .whitespaces).isEmpty { return true }
            let q = query.lowercased()
            return word.german.lowercased().contains(q)
                || word.uzbek.lowercased().contains(q)
                || word.displayGerman.lowercased().contains(q)
        }
    }

    public var body: some View {
        VStack(spacing: 0) {
            // Article color legend
            HStack(spacing: 12) {
                HStack(spacing: 4) {
                    ArticleBadge(article: .der)
                    Text("Tisch").font(.caption)
                }
                HStack(spacing: 4) {
                    ArticleBadge(article: .die)
                    Text("Lampe").font(.caption)
                }
                HStack(spacing: 4) {
                    ArticleBadge(article: .das)
                    Text("Buch").font(.caption)
                }
                Spacer()
                Toggle(isOn: $onlyFavorites) {
                    Image(systemName: onlyFavorites ? "star.fill" : "star")
                        .foregroundStyle(.yellow)
                }
                .toggleStyle(.button)
            }
            .padding(.horizontal)
            .padding(.vertical, 8)

            // Level filter
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    filterChip(title: store.t("Hammasi"), isSelected: selectedLevel == nil) {
                        selectedLevel = nil
                    }
                    ForEach(CEFRLevel.allCases) { level in
                        filterChip(title: level.rawValue, isSelected: selectedLevel == level) {
                            selectedLevel = level
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 8)
            }

            List(filteredWords) { word in
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        if let article = word.article {
                            ArticleBadge(article: article)
                        }
                        Text(word.german)
                            .font(.headline)
                        Text(word.level.rawValue)
                            .font(.caption2.bold())
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(word.level.badgeColor.opacity(0.15), in: Capsule())
                            .foregroundStyle(word.level.badgeColor)
                        Spacer()
                        SpeakButton(text: word.displayGerman)
                        Button {
                            store.toggleFavorite(word.id)
                        } label: {
                            Image(systemName: store.isFavorite(word.id) ? "star.fill" : "star")
                                .foregroundStyle(store.isFavorite(word.id) ? .yellow : .gray)
                        }
                        .buttonStyle(.plain)
                    }

                    Text(store.t(word.uzbek))
                        .font(.body)

                    if let plural = word.plural {
                        Text("\(store.t("Ko‘plik")): \(plural)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        Text(word.exampleDe)
                            .font(.caption)
                            .foregroundStyle(.primary)
                        Text(store.t(word.exampleUz))
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    .padding(8)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.gray.opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
                }
                .padding(.vertical, 4)
            }
        }
        .searchable(text: $query, prompt: store.t("Nemischa yoki o‘zbekcha so‘z..."))
        .navigationTitle(store.t("Lug‘at"))
    }

    private func filterChip(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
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
