import SwiftUI

public struct ProfileView: View {
    @Environment(AppStore.self) private var store

    public init() {}

    public var body: some View {
        Form {
            Section {
                HStack(spacing: 14) {
                    Circle()
                        .fill(Color.blue.opacity(0.15))
                        .frame(width: 56, height: 56)
                        .overlay {
                            Text(String(store.userName.prefix(1)).uppercased())
                                .font(.title2.bold())
                                .foregroundStyle(.blue)
                        }
                    VStack(alignment: .leading, spacing: 4) {
                        TextField(store.t("Ismingiz"), text: Bindable(store).userName)
                            .font(.headline)
                        Text("🔥 \(store.streakDays) \(store.t("kun")) · \(store.xpPoints) XP")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            Section(store.t("Sozlamalar")) {
                Picker(store.t("Yozuv turi"), selection: Bindable(store).script) {
                    ForEach(UzbekScript.allCases, id: \.self) { script in
                        Text(script.rawValue).tag(script)
                    }
                }

                Stepper("\(store.t("Kunlik maqsad")): \(store.dailyGoal) \(store.t("so‘z"))", value: Bindable(store).dailyGoal, in: 5...50, step: 5)
            }

            Section(store.t("Statistika")) {
                LabeledContent(store.t("Sevimli so‘zlar"), value: "\(store.favoriteWordIDs.count)")
                LabeledContent(store.t("Tugatilgan darslar"), value: "\(store.completedLessonIDs.count)")
                LabeledContent(store.t("O‘qilgan matnlar"), value: "\(store.completedReadingIDs.count)")
            }
        }
        .navigationTitle(store.t("Profil"))
    }
}
