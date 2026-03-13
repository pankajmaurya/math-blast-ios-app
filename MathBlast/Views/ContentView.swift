import SwiftUI

enum AppScreen {
    case home
    case session(isEasy: Bool)
    case summary(questions: [Question], results: [Bool])
    case progress
}

struct ContentView: View {
    @StateObject private var store = ProgressStore()
    @State private var screen: AppScreen = .home
    @State private var lastDifficulty: Bool = true

    var body: some View {
        ZStack {
            JungleBackground()

            switch screen {
            case .home:
                HomeView(store: store) { isEasy in
                    lastDifficulty = isEasy
                    screen = .session(isEasy: isEasy)
                } onProgress: {
                    screen = .progress
                }
                .transition(.opacity)

            case .session(let isEasy):
                SessionView(isEasy: isEasy) { questions, results in
                    screen = .summary(questions: questions, results: results)
                } onCancel: {
                    screen = .home
                }
                .transition(.opacity)

            case .summary(let questions, let results):
                SummaryView(
                    questions: questions,
                    results: results,
                    store: store
                ) {
                    screen = .session(isEasy: lastDifficulty)
                } onHome: {
                    screen = .home
                }
                .transition(.opacity)

            case .progress:
                MBProgressView(store: store) {
                    screen = .home
                }
                .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.25), value: UUID())
    }
}
