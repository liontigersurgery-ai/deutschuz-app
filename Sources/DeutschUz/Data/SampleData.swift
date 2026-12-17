import SwiftUI

public enum SampleData {
    public static let words: [VocabWord] = [
        // A1 - Uy-joy & Kundalik
        VocabWord(id: "w1", german: "Tisch", article: .der, plural: "die Tische", uzbek: "stol", level: .a1, partOfSpeech: .noun, topic: "Uy-joy", exampleDe: "Das Buch liegt auf dem Tisch.", exampleUz: "Kitob stol ustida yotibdi."),
        VocabWord(id: "w2", german: "Lampe", article: .die, plural: "die Lampen", uzbek: "lampa, chiroq", level: .a1, partOfSpeech: .noun, topic: "Uy-joy", exampleDe: "Die Lampe ist sehr hell.", exampleUz: "Chiroq juda yorug‘."),
        VocabWord(id: "w3", german: "Buch", article: .das, plural: "die Bücher", uzbek: "kitob", level: .a1, partOfSpeech: .noun, topic: "Ta‘lim va Ausbildung", exampleDe: "Ich lese jeden Tag ein Buch.", exampleUz: "Men har kuni bir kitob o‘qiyman."),
        VocabWord(id: "w4", german: "Haus", article: .das, plural: "die Häuser", uzbek: "uy", level: .a1, partOfSpeech: .noun, topic: "Uy-joy", exampleDe: "Unser Haus hat einen großen Garten.", exampleUz: "Bizning uyimizning katta bog‘i bor."),
        VocabWord(id: "w5", german: "Wohnung", article: .die, plural: "die Wohnungen", uzbek: "kvartira, xonadon", level: .a1, partOfSpeech: .noun, topic: "Uy-joy", exampleDe: "Die Wohnung liegt im Zentrum.", exampleUz: "Kvartira markazda joylashgan."),

        // A1 - Oila va odamlar
        VocabWord(id: "w6", german: "Familie", article: .die, plural: "die Familien", uzbek: "oila", level: .a1, partOfSpeech: .noun, topic: "Oila va odamlar", exampleDe: "Meine Familie wohnt in Taschkent.", exampleUz: "Mening oilam Toshkentda yashaydi."),
        VocabWord(id: "w7", german: "Vater", article: .der, plural: "die Väter", uzbek: "ota", level: .a1, partOfSpeech: .noun, topic: "Oila va odamlar", exampleDe: "Mein Vater arbeitet als Ingenieur.", exampleUz: "Otam muhandis bo‘lib ishlaydi."),
        VocabWord(id: "w8", german: "Mutter", article: .die, plural: "die Mütter", uzbek: "ona", level: .a1, partOfSpeech: .noun, topic: "Oila va odamlar", exampleDe: "Meine Mutter kocht sehr lecker.", exampleUz: "Onam juda mazali ovqat pishiradi."),
        VocabWord(id: "w9", german: "Kind", article: .das, plural: "die Kinder", uzbek: "bola, farzand", level: .a1, partOfSpeech: .noun, topic: "Oila va odamlar", exampleDe: "Das Kind spielt im Park.", exampleUz: "Bola bog‘da o‘ynayapti."),
        VocabWord(id: "w10", german: "Freund", article: .der, plural: "die Freunde", uzbek: "do‘st (o‘g‘il)", level: .a1, partOfSpeech: .noun, topic: "Oila va odamlar", exampleDe: "Er ist mein bester Freund.", exampleUz: "U mening eng yaxshi do‘stim."),

        // A1 - Oziq-ovqat
        VocabWord(id: "w11", german: "Brot", article: .das, plural: "die Brote", uzbek: "non", level: .a1, partOfSpeech: .noun, topic: "Oziq-ovqat", exampleDe: "Ich kaufe frisches Brot.", exampleUz: "Men yangi non sotib olyapman."),
        VocabWord(id: "w12", german: "Wasser", article: .das, plural: nil, uzbek: "suv", level: .a1, partOfSpeech: .noun, topic: "Oziq-ovqat", exampleDe: "Ein Glas Wasser, bitte.", exampleUz: "Bir stakan suv, iltimos."),
        VocabWord(id: "w13", german: "Apfel", article: .der, plural: "die Äpfel", uzbek: "olma", level: .a1, partOfSpeech: .noun, topic: "Oziq-ovqat", exampleDe: "Der Apfel ist süß und rot.", exampleUz: "Olma shirin va qizil."),
        VocabWord(id: "w14", german: "Kaffee", article: .der, plural: nil, uzbek: "qahva", level: .a1, partOfSpeech: .noun, topic: "Oziq-ovqat", exampleDe: "Morgens trinke ich gern Kaffee.", exampleUz: "Ertalab qahva ichishni yaxshi ko‘raman."),

        // A1/A2 - Fe'llar va Predloglar
        VocabWord(id: "w15", german: "an", article: nil, plural: nil, uzbek: "-ga, yonida (predlog)", level: .a1, partOfSpeech: .preposition, topic: "Kundalik", exampleDe: "Ich hänge das Bild an die Wand.", exampleUz: "Rasmni devorga ilaman."),
        VocabWord(id: "w16", german: "lernen", article: nil, plural: nil, uzbek: "o‘rganmoq", level: .a1, partOfSpeech: .verb, topic: "Ta‘lim va Ausbildung", exampleDe: "Wir lernen zusammen Deutsch.", exampleUz: "Biz birga nemis tilini o‘rganyapmiz."),
        VocabWord(id: "w17", german: "arbeiten", article: nil, plural: nil, uzbek: "ishlamoq", level: .a1, partOfSpeech: .verb, topic: "Ish va kasb", exampleDe: "Sie arbeitet in Berlin.", exampleUz: "U Berlinda ishlaydi."),
        VocabWord(id: "w18", german: "verstehen", article: nil, plural: nil, uzbek: "tushunmoq", level: .a1, partOfSpeech: .verb, topic: "Ta‘lim va Ausbildung", exampleDe: "Ich verstehe das Wort nicht.", exampleUz: "Men bu so‘zni tushunmayapman."),

        // A2 - Sayohat & Shahar
        VocabWord(id: "w19", german: "Bahnhof", article: .der, plural: "die Bahnhöfe", uzbek: "temir yo‘l vokzali", level: .a2, partOfSpeech: .noun, topic: "Sayohat", exampleDe: "Der Zug fährt vom Bahnhof ab.", exampleUz: "Poyezd vokzaldan jo‘naydi."),
        VocabWord(id: "w20", german: "Flughafen", article: .der, plural: "die Flughäfen", uzbek: "aeroport", level: .a2, partOfSpeech: .noun, topic: "Sayohat", exampleDe: "Wir fahren mit dem Taxi zum Flughafen.", exampleUz: "Biz aeroportga taksida boramiz."),
        VocabWord(id: "w21", german: "Fahrkarte", article: .die, plural: "die Fahrkarten", uzbek: "yo‘l chiptasi", level: .a2, partOfSpeech: .noun, topic: "Sayohat", exampleDe: "Haben Sie schon eine Fahrkarte?", exampleUz: "Sizda allaqachon chipta bormi?"),
        VocabWord(id: "w22", german: "Gesundheit", article: .die, plural: nil, uzbek: "sog‘liq, salomatlik", level: .a2, partOfSpeech: .noun, topic: "Tana va salomatlik", exampleDe: "Gesundheit ist das Wichtigste.", exampleUz: "Salomatlik eng muhim narsa."),
        VocabWord(id: "w23", german: "Arzt", article: .der, plural: "die Ärzte", uzbek: "shifokor", level: .a2, partOfSpeech: .noun, topic: "Tana va salomatlik", exampleDe: "Ich habe morgen einen Termin beim Arzt.", exampleUz: "Ertaga shifokor qabuliga yozilganman."),

        // B1 - Ish, Ta'lim va Ausbildung
        VocabWord(id: "w24", german: "Ausbildung", article: .die, plural: "die Ausbildungen", uzbek: "kasbiy ta‘lim", level: .b1, partOfSpeech: .noun, topic: "Ta‘lim va Ausbildung", exampleDe: "Er macht eine Ausbildung als Mechatroniker.", exampleUz: "U mexatronika bo‘yicha kasbiy ta‘lim olyapti."),
        VocabWord(id: "w25", german: "Bewerbung", article: .die, plural: "die Bewerbungen", uzbek: "ishga ariza, rezyume", level: .b1, partOfSpeech: .noun, topic: "Ish va kasb", exampleDe: "Ich schreibe heute eine Bewerbung.", exampleUz: "Bugun ishga ariza yozyapman."),
        VocabWord(id: "w26", german: "Erfahrung", article: .die, plural: "die Erfahrungen", uzbek: "tajriba", level: .b1, partOfSpeech: .noun, topic: "Ish va kasb", exampleDe: "Sie hat viel Erfahrung im Marketing.", exampleUz: "Uning marketingda katta tajribasi bor."),
        VocabWord(id: "w27", german: "Vertrag", article: .der, plural: "die Verträge", uzbek: "shartnoma", level: .b1, partOfSpeech: .noun, topic: "Ish va kasb", exampleDe: "Bitte unterschreiben Sie den Vertrag.", exampleUz: "Iltimos, shartnomaga imzo qo‘ying."),
        VocabWord(id: "w28", german: "Prüfung", article: .die, plural: "die Prüfungen", uzbek: "imtihon", level: .b1, partOfSpeech: .noun, topic: "Ta‘lim va Ausbildung", exampleDe: "Die Goethe-Prüfung findet nächste Woche statt.", exampleUz: "Goethe imtihoni kelasi hafta bo‘lib o‘tadi."),

        // B2 / C1
        VocabWord(id: "w29", german: "Herausforderung", article: .die, plural: "die Herausforderungen", uzbek: "sinov, qiyinchilik, chaqiriq", level: .b2, partOfSpeech: .noun, topic: "Ish va kasb", exampleDe: "Eine neue Sprache zu lernen ist eine spannende Herausforderung.", exampleUz: "Yangi til o‘rganish qiziqarli sinovdir."),
        VocabWord(id: "w30", german: "Zusammenhang", article: .der, plural: "die Zusammenhänge", uzbek: "bog‘liqlik, kontekst", level: .b2, partOfSpeech: .noun, topic: "Ta‘lim va Ausbildung", exampleDe: "In diesem Zusammenhang ist das sehr wichtig.", exampleUz: "Bu kontekstda bu juda muhim."),
        VocabWord(id: "w31", german: "Verantwortung", article: .die, plural: nil, uzbek: "mas‘uliyat", level: .b2, partOfSpeech: .noun, topic: "Ish va kasb", exampleDe: "Er übernimmt die volle Verantwortung.", exampleUz: "U to‘liq mas‘uliyatni o‘z zimmasiga oladi."),
        VocabWord(id: "w32", german: "nachhaltig", article: nil, plural: nil, uzbek: "barqaror, uzoq muddatli", level: .c1, partOfSpeech: .adjective, topic: "Ish va kasb", exampleDe: "Wir brauchen nachhaltige Lösungen.", exampleUz: "Bizga barqaror yechimlar kerak.")
    ]

    public static let grammarLessons: [GrammarLesson] = [
        GrammarLesson(
            id: "g1",
            number: 1,
            title: "Artikl: der, die, das",
            subtitle: "Otlarning jinsi va aniq artikllar",
            level: .a1,
            ruleSummaryUz: """
            Nemis tilida har bir otning uchta jinsidan biri bo‘ladi:
            • der (mujskoy / erkak jinsi) — masalan: der Tisch, der Vater
            • die (jenskiy / ayol jinsi) — masalan: die Lampe, die Mutter
            • das (sredniy / o‘rta jins) — masalan: das Buch, das Haus

            Maslahat: Yangi so‘z yodlaganda doim artikli bilan birga yodlang!
            """,
            examples: [
                ("der Tisch — stol", "Ko‘plikda: die Tische"),
                ("die Lampe — chiroq", "Ko‘plikda: die Lampen"),
                ("das Buch — kitob", "Ko‘plikda: die Bücher")
            ],
            exercises: [
                GrammarExercise(id: "ge1", question: "___ Tisch ist groß.", options: ["der", "die", "das"], correctIndex: 0, explanationUz: "Tisch — mujskoy jinsdagi ot: der Tisch."),
                GrammarExercise(id: "ge2", question: "___ Buch liegt hier.", options: ["der", "die", "das"], correctIndex: 2, explanationUz: "Buch — o‘rta jinsdagi ot: das Buch."),
                GrammarExercise(id: "ge3", question: "___ Lampe ist neu.", options: ["der", "die", "das"], correctIndex: 1, explanationUz: "Lampe — ayol jinsdagi ot: die Lampe.")
            ]
        ),
        GrammarLesson(
            id: "g2",
            number: 2,
            title: "Shaxs olmoshlari va sein / haben",
            subtitle: "ich bin, du bist, er/sie/es ist",
            level: .a1,
            ruleSummaryUz: """
            Asosiy fe‘llar: sein (bo‘lmoq) va haben (ega bo‘lmoq).
            • ich bin / habe (men)
            • du bist / hast (sen)
            • er/sie/es ist / hat (u)
            • wir sind / haben (biz)
            • ihr seid / habt (sizlar)
            • sie/Sie sind / haben (ular / Siz)
            """,
            examples: [
                ("Ich bin Student.", "Men talabaman."),
                ("Du hast ein Buch.", "Senda kitob bor."),
                ("Wir sind in Berlin.", "Biz Berlindamiz.")
            ],
            exercises: [
                GrammarExercise(id: "ge4", question: "Ich ___ aus Usbekistan.", options: ["bist", "bin", "ist"], correctIndex: 1, explanationUz: "ich bilan har doim 'bin' ishlatiladi."),
                GrammarExercise(id: "ge5", question: "Wir ___ viel Zeit.", options: ["haben", "habt", "hat"], correctIndex: 0, explanationUz: "wir bilan 'haben' ishlatiladi.")
            ]
        ),
        GrammarLesson(
            id: "g3",
            number: 3,
            title: "Präsens — Hozirgi zamon",
            subtitle: "Fe‘llarning tuslanishi (-e, -st, -t, -en)",
            level: .a1,
            ruleSummaryUz: """
            To‘g‘ri fe‘llar o‘zagiga shaxs qo‘shimchalari qo‘shiladi:
            lernen -> o‘zak: lern-
            • ich lerne (-e)
            • du lernst (-st)
            • er/sie/es lernt (-t)
            • wir/sie/Sie lernen (-en)
            • ihr lernt (-t)
            """,
            examples: [
                ("Ich lerne Deutsch.", "Men nemis tilini o‘rganyapman."),
                ("Er arbeitet heute.", "U bugun ishlayapti.")
            ],
            exercises: [
                GrammarExercise(id: "ge6", question: "Du ___ sehr schnell.", options: ["lerne", "lernst", "lernt"], correctIndex: 1, explanationUz: "du olmoshi uchun -st qo‘shimchasi qo‘shiladi.")
            ]
        ),
        GrammarLesson(
            id: "g4",
            number: 4,
            title: "Nominativ va Akkusativ",
            subtitle: "Bosh va tushum kelishiklari",
            level: .a2,
            ruleSummaryUz: """
            Akkusativ (Kimni? Nimani?) faqat mujskoy (der) artiklida o‘zgaradi:
            • der -> den (ein -> einen)
            • die -> die (o‘zgarmaydi)
            • das -> das (o‘zgarmaydi)
            """,
            examples: [
                ("Ich sehe den Tisch.", "Men stolni ko‘ryapman."),
                ("Ich kaufe ein Buch.", "Men kitob sotib olyapman.")
            ],
            exercises: [
                GrammarExercise(id: "ge7", question: "Ich brauche ___ Stift. (der Stift)", options: ["der", "den", "dem"], correctIndex: 1, explanationUz: "brauchen fe‘li Akkusativ talab qiladi: der -> den.")
            ]
        ),
        GrammarLesson(
            id: "g5",
            number: 5,
            title: "Perfekt — O‘tgan zamon",
            subtitle: "haben / sein + Partizip II",
            level: .b1,
            ruleSummaryUz: """
            Og‘zaki nutqda o‘tgan zamon Perfekt orqali ifodalanadi:
            • Harakat/holat o‘zgarishi fe‘llari (gehen, fahren, fliegen) -> sein bilan
            • Qolgan ko‘pchilik fe‘llar (lernen, machen, kaufen) -> haben bilan
            """,
            examples: [
                ("Ich habe Deutsch gelernt.", "Men nemis tilini o‘rgandim."),
                ("Wir sind nach Berlin gefahren.", "Biz Berlinga bordik.")
            ],
            exercises: [
                GrammarExercise(id: "ge8", question: "Er ___ nach München geflogen.", options: ["hat", "ist", "war"], correctIndex: 1, explanationUz: "fliegen (uchmoq) harakat fe‘li bo‘lgani uchun 'ist' bilan ishlatiladi.")
            ]
        ),
        GrammarLesson(
            id: "g6",
            number: 6,
            title: "Konjunktiv II — Muloyim iltimos va shart",
            subtitle: "würde, hätte, könnte",
            level: .b2,
            ruleSummaryUz: """
            Muloyim iltimos qilish yoki xayoliy vaziyatlarni ifodalash uchun Konjunktiv II ishlatiladi:
            • Könnten Sie mir helfen? (Menga yordam bera olasizmi?)
            • Ich hätte gern einen Kaffee. (Men bir qahva xohlardim.)
            """,
            examples: [
                ("Ich würde gern in Deutschland studieren.", "Men Germaniyada o‘qishni xohlardim.")
            ],
            exercises: [
                GrammarExercise(id: "ge9", question: "___ Sie mir bitte den Weg zeigen?", options: ["Können", "Könnten", "Konnten"], correctIndex: 1, explanationUz: "Muloyim iltimosda Konjunktiv II: Könnten Sie...")
            ]
        )
    ]

    public static let readings: [ReadingText] = [
        ReadingText(
            id: "r1",
            title: "Mein Tag in Taschkent",
            genre: "hikoya",
            level: .a1,
            readMinutes: 2,
            bodyDe: "Hallo! Ich heiße Aziz und wohne in Taschkent. Jeden Morgen stehe ich um sieben Uhr auf. Ich trinke Tee und esse frisches Brot. Danach lerne ich eine Stunde Deutsch. Am Nachmittag arbeite ich im Büro. Abends treffe ich meine Freunde im Park.",
            bodyUz: "Salom! Mening ismim Aziz va men Toshkentda yashayman. Har kuni ertalab soat yettida turaman. Choy ichaman va yangi non yeyman. Shundan so‘ng bir soat nemis tilini o‘rganaman. Tushdan keyin ofisda ishlayman. Kechqurun bog‘da do‘stlarim bilan uchrashaman.",
            keyWords: ["wohne", "Morgen", "frisches Brot", "lernen", "Freunde"]
        ),
        ReadingText(
            id: "r2",
            title: "Am Bahnhof",
            genre: "xabar",
            level: .a2,
            readMinutes: 3,
            bodyDe: "Am Wochenende fährt Dilnoza mit dem Zug nach Samarkand. Sie kauft eine Fahrkarte am Schalter. Der Zug fährt pünktlich um neun Uhr ab. Während der Fahrt liest sie ein interessantes Buch und trinkt Kaffee.",
            bodyUz: "Dam olish kunlari Dilnoza poyezdda Samarqandga boradi. U kassadan chipta sotib oladi. Poyezd roppa-rosa soat to‘qqizda jo‘naydi. Safar davomida u qiziqarli kitob o‘qiydi va qahva ichadi.",
            keyWords: ["Bahnhof", "Fahrkarte", "pünktlich", "Fahrt"]
        ),
        ReadingText(
            id: "r3",
            title: "Ausbildung in Deutschland",
            genre: "maqola",
            level: .b1,
            readMinutes: 4,
            bodyDe: "Viele junge Menschen aus Usbekistan interessieren sich für eine Ausbildung in Deutschland. Man lernt nicht nur Theorie in der Berufsschule, sondern sammelt auch praktische Erfahrung im Betrieb. Dafür braucht man meistens das Sprachniveau B1 oder B2.",
            bodyUz: "O‘zbekistondagi ko‘plab yoshlar Germaniyada kasbiy ta‘lim (Ausbildung) olishga qiziqishadi. Kasb-hunar maktabida nafaqat nazariya o‘rganiladi, balki korxonada amaliy tajriba ham to‘planadi. Buning uchun odatda B1 yoki B2 til darajasi kerak bo‘ladi.",
            keyWords: ["Ausbildung", "Berufsschule", "Erfahrung", "Sprachniveau"]
        )
    ]

    public static let topics: [TopicPack] = [
        TopicPack(id: "t1", title: "Oila va odamlar", category: "Hayot", icon: "person.3.fill", color: .blue, description: "Oila a‘zolari, do‘stlar va kundalik munosabatlar"),
        TopicPack(id: "t2", title: "Uy-joy", category: "Hayot", icon: "house.fill", color: .orange, description: "Xonalar, mebel va ijara uy so‘zlari"),
        TopicPack(id: "t3", title: "Oziq-ovqat", category: "Hayot", icon: "fork.knife", color: .green, description: "Mevalar, ichimliklar va restoran iboralari"),
        TopicPack(id: "t4", title: "Ta‘lim va Ausbildung", category: "Ta‘lim", icon: "graduationcap.fill", color: .purple, description: "Universitet, kasbiy ta‘lim va imtihonlar"),
        TopicPack(id: "t5", title: "Ish va kasb", category: "Ish", icon: "briefcase.fill", color: .indigo, description: "Rezyume, suhbat, shartnoma va ofis"),
        TopicPack(id: "t6", title: "Sayohat", category: "Sayohat", icon: "airplane", color: .teal, description: "Vokzal, aeroport, chipta va mehmonxona")
    ]
}
