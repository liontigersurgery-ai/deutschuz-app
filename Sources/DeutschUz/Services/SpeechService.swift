import AVFoundation
import Foundation

@Observable
public final class SpeechService {
    public static let shared = SpeechService()
    private let synthesizer = AVSpeechSynthesizer()
    public var isSlowMode: Bool = false

    private init() {}

    public func speakGerman(_ text: String, slow: Bool? = nil) {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "de-DE")
        let useSlow = slow ?? isSlowMode
        utterance.rate = useSlow ? 0.36 : 0.48
        utterance.pitchMultiplier = 1.0
        synthesizer.speak(utterance)
    }

    public func stop() {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
    }
}
