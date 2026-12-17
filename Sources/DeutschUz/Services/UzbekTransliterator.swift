import Foundation

public enum UzbekTransliterator {
    public static func format(_ text: String, script: UzbekScript) -> String {
        switch script {
        case .latin:
            return text
        case .cyrillic:
            return toCyrillic(text)
        }
    }

    public static func toCyrillic(_ input: String) -> String {
        var result = input

        // Multi-character sequences first (order matters)
        let multiReplacements: [(String, String)] = [
            ("O‘", "Ў"), ("o‘", "ў"),
            ("O'", "Ў"), ("o'", "ў"),
            ("G‘", "Ғ"), ("g‘", "ғ"),
            ("G'", "Ғ"), ("g'", "ғ"),
            ("Sh", "Ш"), ("SH", "Ш"), ("sh", "ш"),
            ("Ch", "Ч"), ("CH", "Ч"), ("ch", "ч"),
            ("Ng", "Нг"), ("NG", "НГ"), ("ng", "нг"),
            ("Ye", "Е"), ("YE", "Е"), ("ye", "е"),
            ("Yo", "Ё"), ("YO", "Ё"), ("yo", "ё"),
            ("Yu", "Ю"), ("YU", "Ю"), ("yu", "ю"),
            ("Ya", "Я"), ("YA", "Я"), ("ya", "я"),
            ("Ts", "Ц"), ("TS", "Ц"), ("ts", "ц"),
            ("’", "ъ"), ("'", "ъ")
        ]

        for (lat, cyr) in multiReplacements {
            result = result.replacingOccurrences(of: lat, with: cyr)
        }

        let singleMap: [Character: Character] = [
            "A": "А", "a": "а",
            "B": "Б", "b": "б",
            "D": "Д", "d": "д",
            "E": "Э", "e": "э",
            "F": "Ф", "f": "ф",
            "G": "Г", "g": "г",
            "H": "Ҳ", "h": "ҳ",
            "I": "И", "i": "и",
            "J": "Ж", "j": "ж",
            "K": "К", "k": "к",
            "L": "Л", "l": "л",
            "M": "М", "m": "м",
            "N": "Н", "n": "н",
            "O": "О", "o": "о",
            "P": "П", "p": "п",
            "Q": "Қ", "q": "қ",
            "R": "Р", "r": "р",
            "S": "С", "s": "с",
            "T": "Т", "t": "т",
            "U": "У", "u": "у",
            "V": "В", "v": "в",
            "X": "Х", "x": "х",
            "Y": "Й", "y": "й",
            "Z": "З", "z": "з"
        ]

        return String(result.map { singleMap[$0] ?? $0 })
    }
}
