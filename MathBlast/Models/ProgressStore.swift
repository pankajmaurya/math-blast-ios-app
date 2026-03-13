import Foundation
import Combine

class ProgressStore: ObservableObject {
    @Published private(set) var history: [SessionResult] = []

    private let key = "mathblast_history"

    var totalSessions: Int { history.count }
    var totalQuestions: Int { history.reduce(0) { $0 + $1.total } }
    var totalCorrect: Int { history.reduce(0) { $0 + $1.correct } }
    var overallAccuracy: Double {
        guard totalQuestions > 0 else { return 0 }
        return Double(totalCorrect) / Double(totalQuestions) * 100
    }

    init() {
        load()
    }

    func add(_ result: SessionResult) {
        history.append(result)
        save()
    }

    private func save() {
        if let data = try? JSONEncoder().encode(history) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    private func load() {
        guard
            let data = UserDefaults.standard.data(forKey: key),
            let saved = try? JSONDecoder().decode([SessionResult].self, from: data)
        else { return }
        history = saved
    }
}
