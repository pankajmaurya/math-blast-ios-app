import SwiftUI

struct SummaryView: View {
    let questions: [Question]
    let results: [Bool]
    @ObservedObject var store: ProgressStore
    let onRetry: () -> Void
    let onHome: () -> Void

    @State private var saved = false

    private var correct: Int { results.filter { $0 }.count }
    private var stars: Int {
        switch correct {
        case 5:       return 4
        case 4:       return 3
        case 2, 3:    return 2
        default:      return 1
        }
    }
    private var message: String {
        switch correct {
        case 5:    return "Perfect score! 🏆"
        case 4:    return "Amazing work! 🌟"
        case 3:    return "Great job! 🦜"
        default:   return "Keep practising! 💪"
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // Hero
                VStack(spacing: 6) {
                    Text("🏆").font(.system(size: 44))
                    Text("\(correct) / 5")
                        .font(.custom("AvenirNext-Heavy", size: 52))
                        .foregroundColor(Jungle.text)
                    Text("questions correct")
                        .font(.system(size: 12))
                        .foregroundColor(Jungle.textMuted)

                    // Stars
                    HStack(spacing: 6) {
                        ForEach(1...4, id: \.self) { i in
                            Text(i <= stars ? "★" : "☆")
                                .font(.system(size: 24))
                                .foregroundColor(i <= stars ? Jungle.gold : Jungle.border)
                        }
                    }
                    .padding(.vertical, 2)

                    Text(message)
                        .font(.custom("AvenirNext-Heavy", size: 15))
                        .foregroundColor(Jungle.accentBright)
                }
                .padding(.top, 24)

                // Per-question review
                VStack(spacing: 8) {
                    ForEach(Array(zip(questions, results).enumerated()), id: \.offset) { _, pair in
                        let (q, correct) = pair
                        HStack(spacing: 10) {
                            Text(correct ? "✅" : "❌")
                                .font(.system(size: 18))

                            VStack(alignment: .leading, spacing: 2) {
                                Text("\(q.a) + \(q.b) = \(q.correct)")
                                    .font(.custom("AvenirNext-Heavy", size: 14))
                                    .foregroundColor(Jungle.text)
                                Text(correct ? "Correct!" : "Wrong — correct answer: \(q.correct)")
                                    .font(.system(size: 11))
                                    .foregroundColor(correct ? Jungle.textMuted : Jungle.wrong)
                            }
                            Spacer()
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(CardBackground())
                    }
                }
                .padding(.horizontal, 20)

                // Buttons
                VStack(spacing: 10) {
                    PrimaryButton(title: "Play Again", icon: "🌴", action: onRetry)
                    SecondaryButton(title: "🏠 Home", action: onHome)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
        }
        .onAppear { saveSession() }
    }

    private func saveSession() {
        guard !saved else { return }
        saved = true
        store.add(SessionResult(correct: correct, total: questions.count))
    }
}
