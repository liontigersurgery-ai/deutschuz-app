import SwiftUI

@Observable
public final class AppStore {
    public var userName: String {
        didSet { UserDefaults.standard.set(userName, forKey: "du_userName") }
    }
    public var script: UzbekScript {
        didSet { UserDefaults.standard.set(script.rawValue, forKey: "du_script") }
    }
    public var dailyGoal: Int {
        didSet { UserDefaults.standard.set(dailyGoal, forKey: "du_dailyGoal") }
    }
    public var todayWordsCount: Int {
        didSet { UserDefaults.standard.set(todayWordsCount, forKey: "du_todayWords") }
    }
    public var streakDays: Int {
        didSet { UserDefaults.standard.set(streakDays, forKey: "du_streak") }
    }
    public var xpPoints: Int {
        didSet { UserDefaults.standard.set(xpPoints, forKey: "du_xp") }
    }
    public var favoriteWordIDs: Set<String> {
        didSet {
            UserDefaults.standard.set(Array(favoriteWordIDs), forKey: "du_favorites")
        }
    }
    public var completedLessonIDs: Set<String> {
        didSet {
            UserDefaults.standard.set(Array(completedLessonIDs), forKey: "du_completedLessons")
        }
    }
    public var completedReadingIDs: Set<String> {
        didSet {
            UserDefaults.standard.set(Array(completedReadingIDs), forKey: "du_completedReadings")
        }
    }
    public var srsStates: [String: SRSCardState] {
        didSet {
            if let data = try? JSONEncoder().encode(srsStates) {
                UserDefaults.standard.set(data, forKey: "du_srsStates")
            }
        }
    }

    public init() {
        self.userName = UserDefaults.standard.string(forKey: "du_userName") ?? "Mehmon"
        let savedScript = UserDefaults.standard.string(forKey: "du_script") ?? UzbekScript.latin.rawValue
        self.script = UzbekScript(rawValue: savedScript) ?? .latin
        let goal = UserDefaults.standard.integer(forKey: "du_dailyGoal")
        self.dailyGoal = goal > 0 ? goal : 10
        self.todayWordsCount = UserDefaults.standard.integer(forKey: "du_todayWords")
        let streak = UserDefaults.standard.integer(forKey: "du_streak")
        self.streakDays = streak > 0 ? streak : 1
        self.xpPoints = UserDefaults.standard.integer(forKey: "du_xp")
        self.favoriteWordIDs = Set(UserDefaults.standard.stringArray(forKey: "du_favorites") ?? [])
        self.completedLessonIDs = Set(UserDefaults.standard.stringArray(forKey: "du_completedLessons") ?? [])
        self.completedReadingIDs = Set(UserDefaults.standard.stringArray(forKey: "du_completedReadings") ?? [])

        if let data = UserDefaults.standard.data(forKey: "du_srsStates"),
           let decoded = try? JSONDecoder().decode([String: SRSCardState].self, from: data) {
            self.srsStates = decoded
        } else {
            self.srsStates = [:]
        }
    }

    public func t(_ text: String) -> String {
        UzbekTransliterator.format(text, script: script)
    }

    public func toggleFavorite(_ wordID: String) {
        if favoriteWordIDs.contains(wordID) {
            favoriteWordIDs.remove(wordID)
        } else {
            favoriteWordIDs.insert(wordID)
        }
    }

    public func isFavorite(_ wordID: String) -> Bool {
        favoriteWordIDs.contains(wordID)
    }

    /// SM-2 Spaced Repetition update (quality: 1=Again, 2=Hard, 3=Good, 4=Easy)
    public func reviewWord(_ wordID: String, quality: Int) {
        var state = srsStates[wordID] ?? SRSCardState()
        let q = Double(max(1, min(4, quality)))

        if quality < 2 {
            state.repetitions = 0
            state.intervalDays = 1
        } else {
            if state.repetitions == 0 {
                state.intervalDays = 1
            } else if state.repetitions == 1 {
                state.intervalDays = 3
            } else {
                state.intervalDays = Int(round(Double(state.intervalDays) * state.easeFactor))
            }
            state.repetitions += 1
        }

        state.easeFactor = max(1.3, state.easeFactor + (0.1 - (4.0 - q) * (0.08 + (4.0 - q) * 0.02)))
        state.nextReviewDate = Calendar.current.date(byAdding: .day, value: state.intervalDays, to: Date()) ?? Date()
        srsStates[wordID] = state

        todayWordsCount += 1
        xpPoints += (quality * 5)
    }

    public func completeLesson(_ lessonID: String) {
        if !completedLessonIDs.contains(lessonID) {
            completedLessonIDs.insert(lessonID)
            xpPoints += 30
        }
    }

    public func completeReading(_ readingID: String) {
        if !completedReadingIDs.contains(readingID) {
            completedReadingIDs.insert(readingID)
            xpPoints += 25
        }
    }

    public func addXP(_ amount: Int) {
        xpPoints += amount
    }
}
