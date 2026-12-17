import SwiftUI

public struct ReadingListView: View {
    @Environment(AppStore.self) private var store

    public init() {}

    public var body: some View {
        List(SampleData.readings) { text in
            NavigationLink {
                ReadingDetailView(reading: text)
            } label: {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(text.level.rawValue)
                            .font(.caption.bold())
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(text.level.badgeColor.opacity(0.15), in: Capsule())
                            .foregroundStyle(text.level.badgeColor)
                        Text(store.t(text.genre))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Spacer()
                        if store.completedReadingIDs.contains(text.id) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.green)
                        }
                    }
                    Text(text.title)
                        .font(.headline)
                    Text("\(text.readMinutes) \(store.t("daqiqa"))")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 4)
            }
        }
        .navigationTitle(store.t("Matnlar"))
    }
}

public struct ReadingDetailView: View {
    @Environment(AppStore.self) private var store
    public let reading: ReadingText
    @State private var showTranslation = false

    public init(reading: ReadingText) {
        self.reading = reading
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                HStack {
                    SpeakButton(text: reading.bodyDe)
                    SpeakButton(text: reading.bodyDe, slow: true)
                    Spacer()
                    Toggle(store.t("Tarjima"), isOn: $showTranslation)
                        .toggleStyle(.button)
                }

                Text(reading.bodyDe)
                    .font(.body)
                    .lineSpacing(6)
                    .padding()
                    .background(.background, in: RoundedRectangle(cornerRadius: 16))

                if showTranslation {
                    Text(store.t(reading.bodyUz))
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .lineSpacing(6)
                        .padding()
                        .background(Color.blue.opacity(0.06), in: RoundedRectangle(cornerRadius: 16))
                }

                Button {
                    store.completeReading(reading.id)
                } label: {
                    Label(
                        store.completedReadingIDs.contains(reading.id)
                            ? store.t("O‘qib bo‘lindi ✓")
                            : store.t("O‘qib bo‘ldim (+25 XP)"),
                        systemImage: "checkmark.circle.fill"
                    )
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green.opacity(0.18), in: RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(.green)
                }
                .buttonStyle(.plain)
            }
            .padding()
        }
        .background(Color.gray.opacity(0.06))
        .navigationTitle(reading.title)
    }
}

public struct TopicsView: View {
    @Environment(AppStore.self) private var store

    public init() {}

    public var body: some View {
        List(SampleData.topics) { topic in
            HStack(spacing: 14) {
                Image(systemName: topic.icon)
                    .font(.title2)
                    .foregroundStyle(topic.color)
                    .frame(width: 44, height: 44)
                    .background(topic.color.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 4) {
                    Text(store.t(topic.title))
                        .font(.headline)
                    Text(store.t(topic.description))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.vertical, 4)
        }
        .navigationTitle(store.t("Mavzular"))
    }
}
