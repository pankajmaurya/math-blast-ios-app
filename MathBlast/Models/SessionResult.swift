import Foundation

struct SessionResult: Codable, Identifiable {
    let id: UUID
    let date: Date
    let correct: Int
    let total: Int

    var accuracy: Double {
        guard total > 0 else { return 0 }
        return Double(correct) / Double(total) * 100
    }

    var stars: Int {
        switch correct {
        case 5:       return 4
        case 4:       return 3
        case 2, 3:    return 2
        default:      return 1
        }
    }

    var formattedDate: String {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f.string(from: date)
    }

    init(correct: Int, total: Int) {
        self.id = UUID()
        self.date = Date()
        self.correct = correct
        self.total = total
    }
}
