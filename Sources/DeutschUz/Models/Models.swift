import SwiftUI

public enum CEFRLevel: String, CaseIterable, Codable, Identifiable {
    case a1 = "A1"
    case a2 = "A2"
    case b1 = "B1"
    case b2 = "B2"
    case c1 = "C1"

    public var id: String { rawValue }

    public var uzbekTitle: String {
        switch self {
        case .a1: return "Boshlang‘ich"
        case .a2: return "Elementar"
        case .b1: return "O‘rta"
        case .b2: return "O‘rtadan yuqori"
        case .c1: return "Ilg‘or"
        }
    }

    public var badgeColor: Color {
        switch self {
        case .a1: return .green
        case .a2: return .teal
        case .b1: return .blue
        case .b2: return .indigo
        case .c1: return .purple
        }
    }
}

public enum GermanArticle: String, CaseIterable, Codable {
    case der
    case die
    case das

    public var color: Color {
        switch self {
        case .der: return Color(red: 0.10, green: 0.45, blue: 0.91) // Royal Blue
        case .die: return Color(red: 0.88, green: 0.22, blue: 0.42) // Pink/Red
        case .das: return Color(red: 0.13, green: 0.65, blue: 0.36) // Emerald Green
        }
    }

    public var softBackground: Color {
        color.opacity(0.12)
    }
}

public enum PartOfSpeech: String, Codable {
    case noun = "ot"
    case verb = "fe‘l"
    case adjective = "sifat"
    case preposition = "predlog"
    case adverb = "ravish"
    case phrase = "ibora"
}

public struct VocabWord: Identifiable, Codable, Hashable {
    public let id: String
    public let german: String
    public let article: GermanArticle?
    public let plural: String?
    public let uzbek: String
    public let level: CEFRLevel
    public let partOfSpeech: PartOfSpeech
    public let topic: String
    public let exampleDe: String
    public let exampleUz: String

    public var displayGerman: String {
        if let article {
            return "\(article.rawValue) \(german)"
        }
        return german
    }
}

public struct GrammarExercise: Identifiable, Codable, Hashable {
    public let id: String
    public let question: String
    public let options: [String]
    public let correctIndex: Int
    public let explanationUz: String
}

public struct GrammarLesson: Identifiable, Codable, Hashable {
    public let id: String
    public let number: Int
    public let title: String
    public let subtitle: String
    public let level: CEFRLevel
    public let ruleSummaryUz: String
    public let examples: [(de: String, uz: String)]
    public let exercises: [GrammarExercise]

    public static func == (lhs: GrammarLesson, rhs: GrammarLesson) -> Bool {
        lhs.id == rhs.id
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    enum CodingKeys: String, CodingKey {
        case id, number, title, subtitle, level, ruleSummaryUz, exercises
    }

    public init(
        id: String,
        number: Int,
        title: String,
        subtitle: String,
        level: CEFRLevel,
        ruleSummaryUz: String,
        examples: [(de: String, uz: String)],
        exercises: [GrammarExercise]
    ) {
        self.id = id
        self.number = number
        self.title = title
        self.subtitle = subtitle
        self.level = level
        self.ruleSummaryUz = ruleSummaryUz
        self.examples = examples
        self.exercises = exercises
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        number = try container.decode(Int.self, forKey: .number)
        title = try container.decode(String.self, forKey: .title)
        subtitle = try container.decode(String.self, forKey: .subtitle)
        level = try container.decode(CEFRLevel.self, forKey: .level)
        ruleSummaryUz = try container.decode(String.self, forKey: .ruleSummaryUz)
        exercises = try container.decode([GrammarExercise].self, forKey: .exercises)
        examples = []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(number, forKey: .number)
        try container.encode(title, forKey: .title)
        try container.encode(subtitle, forKey: .subtitle)
        try container.encode(level, forKey: .level)
        try container.encode(ruleSummaryUz, forKey: .ruleSummaryUz)
        try container.encode(exercises, forKey: .exercises)
    }
}

public struct ReadingText: Identifiable, Hashable {
    public let id: String
    public let title: String
    public let genre: String
    public let level: CEFRLevel
    public let readMinutes: Int
    public let bodyDe: String
    public let bodyUz: String
    public let keyWords: [String]
}

public struct TopicPack: Identifiable, Hashable {
    public let id: String
    public let title: String
    public let category: String
    public let icon: String
    public let color: Color
    public let description: String
}

public struct SRSCardState: Codable {
    public var repetitions: Int = 0
    public var intervalDays: Int = 0
    public var easeFactor: Double = 2.5
    public var nextReviewDate: Date = Date()
}

public enum UzbekScript: String, CaseIterable, Codable {
    case latin = "Lotin"
    case cyrillic = "Кирилл"
}

public enum AppTab: String, CaseIterable, Identifiable {
    case home = "Bosh sahifa"
    case dictionary = "Lug‘at"
    case learn = "Yodlash"
    case grammar = "Grammatika"
    case profile = "Profil"

    public var id: String { rawValue }

    public var icon: String {
        switch self {
        case .home: return "house.fill"
        case .dictionary: return "book.fill"
        case .learn: return "rectangle.stack.fill"
        case .grammar: return "text.book.closed.fill"
        case .profile: return "person.crop.circle.fill"
        }
    }
}
