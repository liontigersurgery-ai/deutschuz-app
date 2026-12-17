import SwiftUI

public struct HomeView: View {
    @Environment(AppStore.self) private var store
    @Binding public var selectedTab: AppTab
    @State private var searchText = ""
    @State private var showGames = false
    @State private var showReadings = false
    @State private var showTopics = false

    public init(selectedTab: Binding<AppTab>) {
        self._selectedTab = selectedTab
    }

    private var wordOfTheDay: VocabWord {
        SampleData.words[0] // der Tisch
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(store.t("Salom, \(store.userName)! 👋"))
                            .font(.title2.bold())
                        Text(store.t("Bugun yangi imkoniyatlar kuni!"))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()

                    // Script toggle pill
                    Picker("", selection: Binding(
                        get: { store.script },
                        set: { store.script = $0 }
                    )) {
                        ForEach(UzbekScript.allCases, id: \.self) { script in
                            Text(script.rawValue).tag(script)
                        }
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 140)

                    HStack(spacing: 4) {
                        Text("🔥 \(store.streakDays)")
                            .font(.subheadline.bold())
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.orange.opacity(0.15), in: Capsule())
                }

                // Daily Goal Card
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Label(store.t("Kunlik maqsad"), systemImage: "target")
                            .font(.headline)
                        Spacer()
                        Text("\(store.todayWordsCount)/\(store.dailyGoal) \(store.t("so‘z"))")
                            .font(.subheadline.bold())
                            .foregroundStyle(.blue)
                    }
                    ProgressView(value: min(1.0, Double(store.todayWordsCount) / Double(max(1, store.dailyGoal))))
                        .tint(.blue)
                    HStack {
                        Text("XP: \(store.xpPoints)")
                            .font(.caption.bold())
                            .foregroundStyle(.secondary)
                        Spacer()
                        Button(store.t("Yodlashni boshlash →")) {
                            selectedTab = .learn
                        }
                        .font(.caption.bold())
                    }
                }
                .padding()
                .background(.background, in: RoundedRectangle(cornerRadius: 16))
                .shadow(color: .black.opacity(0.05), radius: 8, y: 2)

                // Feature Grid
                Text(store.t("Bo‘limlar"))
                    .font(.headline)

                LazyVGrid(columns: [GridItem(.adaptive(minimum: 155), spacing: 12)], spacing: 12) {
                    featureCard(title: "Lug‘at", subtitle: "So‘zlar va tarjima", icon: "book.fill", color: .blue) {
                        selectedTab = .dictionary
                    }
                    featureCard(title: "So‘z yodlash", subtitle: "SRS kartochkalar", icon: "rectangle.stack.fill", color: .green) {
                        selectedTab = .learn
                    }
                    featureCard(title: "Grammatika", subtitle: "Qoidalar va mashqlar", icon: "text.book.closed.fill", color: .orange) {
                        selectedTab = .grammar
                    }
                    featureCard(title: "O‘yinlar", subtitle: "der·die·das, Tarjima", icon: "gamecontroller.fill", color: .purple) {
                        showGames = true
                    }
                    featureCard(title: "Matnlar", subtitle: "O‘qish va tushunish", icon: "doc.text.fill", color: .pink) {
                        showReadings = true
                    }
                    featureCard(title: "Mavzular", subtitle: "Mavzuli to‘plamlar", icon: "square.grid.2x2.fill", color: .teal) {
                        showTopics = true
                    }
                }

                // Word of the Day
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text(store.t("Kun so‘zi"))
                            .font(.headline)
                        Spacer()
                        Text(wordOfTheDay.level.rawValue)
                            .font(.caption.bold())
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(wordOfTheDay.level.badgeColor.opacity(0.15), in: Capsule())
                            .foregroundStyle(wordOfTheDay.level.badgeColor)
                    }

                    HStack(alignment: .center, spacing: 12) {
                        if let article = wordOfTheDay.article {
                            ArticleBadge(article: article)
                        }
                        Text(wordOfTheDay.german)
                            .font(.title2.bold())
                        Spacer()
                        SpeakButton(text: wordOfTheDay.displayGerman)
                        SpeakButton(text: wordOfTheDay.displayGerman, slow: true)
                    }

                    Text(store.t(wordOfTheDay.uzbek))
                        .font(.body.weight(.medium))

                    Divider()

                    VStack(alignment: .leading, spacing: 4) {
                        Text(wordOfTheDay.exampleDe)
                            .font(.subheadline)
                        Text(store.t(wordOfTheDay.exampleUz))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding()
                .background(.background, in: RoundedRectangle(cornerRadius: 16))
                .shadow(color: .black.opacity(0.05), radius: 8, y: 2)
            }
            .padding()
        }
        .background(Color.gray.opacity(0.06))
        .sheet(isPresented: $showGames) {
            NavigationStack { GamesView() }
        }
        .sheet(isPresented: $showReadings) {
            NavigationStack { ReadingListView() }
        }
        .sheet(isPresented: $showTopics) {
            NavigationStack { TopicsView() }
        }
    }

    private func featureCard(title: String, subtitle: String, icon: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(color)
                    .padding(10)
                    .background(color.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                Text(store.t(title))
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(store.t(subtitle))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(.background, in: RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.04), radius: 6, y: 2)
        }
        .buttonStyle(.plain)
    }
}
