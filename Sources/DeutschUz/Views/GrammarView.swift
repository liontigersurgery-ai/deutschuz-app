import SwiftUI

public struct GrammarView: View {
    @Environment(AppStore.self) private var store
    @State private var selectedLevel: CEFRLevel = .a1

    public init() {}

    private var lessonsForLevel: [GrammarLesson] {
        SampleData.grammarLessons.filter { $0.level == selectedLevel }
    }

    public var body: some View {
        VStack(spacing: 0) {
            Picker("", selection: $selectedLevel) {
                ForEach(CEFRLevel.allCases) { level in
                    Text(level.rawValue).tag(level)
                }
            }
            .pickerStyle(.segmented)
            .padding()

            List(lessonsForLevel) { lesson in
                NavigationLink {
                    GrammarDetailView(lesson: lesson)
                } label: {
                    HStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(store.completedLessonIDs.contains(lesson.id) ? Color.green.opacity(0.15) : Color.blue.opacity(0.12))
                                .frame(width: 40, height: 40)
                            if store.completedLessonIDs.contains(lesson.id) {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.green)
                                    .bold()
                            } else {
                                Text("\(lesson.number)")
                                    .font(.headline)
                                    .foregroundStyle(.blue)
                            }
                        }
                        VStack(alignment: .leading, spacing: 4) {
                            Text(store.t(lesson.title))
                                .font(.headline)
                            Text(store.t(lesson.subtitle))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle(store.t("Grammatika"))
    }
}

public struct GrammarDetailView: View {
    @Environment(AppStore.self) private var store
    public let lesson: GrammarLesson
    @State private var selectedAnswers: [String: Int] = [:]

    public init(lesson: GrammarLesson) {
        self.lesson = lesson
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Rule card
                VStack(alignment: .leading, spacing: 10) {
                    Text(store.t("Qoida"))
                        .font(.headline)
                        .foregroundStyle(.blue)
                    Text(store.t(lesson.ruleSummaryUz))
                        .font(.body)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.background, in: RoundedRectangle(cornerRadius: 16))

                // Examples
                if !lesson.examples.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(store.t("Misollar"))
                            .font(.headline)
                        ForEach(Array(lesson.examples.enumerated()), id: \.offset) { _, ex in
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(ex.de).font(.subheadline.bold())
                                    Text(store.t(ex.uz)).font(.caption).foregroundStyle(.secondary)
                                }
                                Spacer()
                                SpeakButton(text: ex.de)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .padding()
                    .background(.background, in: RoundedRectangle(cornerRadius: 16))
                }

                // Exercises
                VStack(alignment: .leading, spacing: 14) {
                    Text(store.t("Mashqlar"))
                        .font(.headline)

                    ForEach(lesson.exercises) { ex in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(ex.question)
                                .font(.subheadline.bold())

                            HStack(spacing: 8) {
                                ForEach(Array(ex.options.enumerated()), id: \.offset) { idx, option in
                                    let chosen = selectedAnswers[ex.id]
                                    let isChosen = chosen == idx
                                    let isCorrect = idx == ex.correctIndex
                                    Button {
                                        selectedAnswers[ex.id] = idx
                                        if isCorrect {
                                            store.addXP(10)
                                        }
                                        if selectedAnswers.count == lesson.exercises.count {
                                            store.completeLesson(lesson.id)
                                        }
                                    } label: {
                                        Text(option)
                                            .font(.subheadline.bold())
                                            .padding(.horizontal, 14)
                                            .padding(.vertical, 8)
                                            .background(
                                                isChosen
                                                    ? (isCorrect ? Color.green.opacity(0.2) : Color.red.opacity(0.2))
                                                    : Color.gray.opacity(0.12),
                                                in: RoundedRectangle(cornerRadius: 10)
                                            )
                                            .foregroundStyle(
                                                isChosen ? (isCorrect ? .green : .red) : .primary
                                            )
                                    }
                                    .buttonStyle(.plain)
                                }
                            }

                            if let chosen = selectedAnswers[ex.id] {
                                Text(store.t(ex.explanationUz))
                                    .font(.caption)
                                    .foregroundStyle(chosen == ex.correctIndex ? .green : .orange)
                            }
                        }
                        .padding()
                        .background(.background, in: RoundedRectangle(cornerRadius: 14))
                    }
                }
            }
            .padding()
        }
        .background(Color.gray.opacity(0.06))
        .navigationTitle(store.t(lesson.title))
    }
}
