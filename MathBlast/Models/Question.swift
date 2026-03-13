import Foundation

struct Question: Identifiable {
    let id = UUID()
    let a: Int
    let b: Int
    let correct: Int
    let choices: [Int]

    // Standard: any 2-digit addition (may require carrying)
    static func generate() -> Question {
        let a = Int.random(in: 10...79)
        let b = Int.random(in: 10...79)
        return makeQuestion(a: a, b: b)
    }

    // Easy: no carrying needed — ones digits sum ≤ 9, tens digits sum ≤ 9
    static func generateNoCarry() -> Question {
        var a: Int
        var b: Int
        repeat {
            a = Int.random(in: 10...79)
            b = Int.random(in: 10...79)
        } while (a % 10 + b % 10 > 9) || (a / 10 + b / 10 > 9)
        return makeQuestion(a: a, b: b)
    }

    private static func makeQuestion(a: Int, b: Int) -> Question {
        let correct = a + b

        var wrongs = Set<Int>()
        while wrongs.count < 3 {
            let offset = Int.random(in: 1...9) * (Bool.random() ? 1 : -1)
            let candidate = correct + offset
            if candidate > 0 && candidate != correct {
                wrongs.insert(candidate)
            }
        }

        let choices = ([correct] + Array(wrongs)).shuffled()
        return Question(a: a, b: b, correct: correct, choices: choices)
    }
}
