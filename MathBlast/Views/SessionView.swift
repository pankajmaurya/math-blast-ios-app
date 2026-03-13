import SwiftUI

struct SessionView: View {
    let isEasy: Bool
    let onComplete: ([Question], [Bool]) -> Void
    let onCancel: () -> Void

    @State private var questions: [Question]
    @State private var current = 0
    @State private var results: [Bool] = []
    @State private var answered = false
    @State private var selectedIdx: Int? = nil
    @State private var showExplanation = false

    init(isEasy: Bool, onComplete: @escaping ([Question], [Bool]) -> Void, onCancel: @escaping () -> Void) {
        self.isEasy = isEasy
        self.onComplete = onComplete
        self.onCancel = onCancel
        let qs = (0..<5).map { _ in isEasy ? Question.generateNoCarry() : Question.generate() }
        _questions = State(initialValue: qs)
    }

    private var q: Question { questions[current] }

    var body: some View {
        VStack(spacing: 0) {

            // Top bar
            HStack {
                Button(action: onCancel) {
                    Image(systemName: "xmark")
                        .foregroundColor(Jungle.textMuted)
                        .padding(8)
                }
                Spacer()
                HStack(spacing: 6) {
                    ForEach(0..<questions.count, id: \.self) { i in
                        Circle()
                            .fill(i < current ? Jungle.accentDim : i == current ? Jungle.accentBright : Jungle.border)
                            .frame(width: 10, height: 10)
                            .shadow(color: i == current ? Jungle.accent.opacity(0.7) : .clear, radius: 4)
                            .animation(.spring(), value: current)
                    }
                }
                Spacer()
                Text(isEasy ? "🐣 Easy" : "🦁 Standard")
                    .font(.system(size: 12))
                    .foregroundColor(Jungle.textMuted)
                    .padding(8)
            }
            .padding(.horizontal, 12)
            .padding(.top, 8)

            Spacer()

            // Question card
            VStack(spacing: 6) {
                ZStack {
                    CardBackground()
                    VStack(spacing: 6) {
                        HStack {
                            Text("🌿").font(.system(size: 28)).opacity(0.3)
                            Spacer()
                            Text("🌿").font(.system(size: 28)).opacity(0.3).scaleEffect(x: -1)
                        }
                        Text("\(q.a) + \(q.b)")
                            .font(.custom("AvenirNext-Heavy", size: 48))
                            .foregroundColor(Jungle.text)
                        Text("What is the answer?")
                            .font(.system(size: 13))
                            .foregroundColor(Jungle.textMuted)
                        HStack {
                            Text("🌿").font(.system(size: 28)).opacity(0.3).scaleEffect(x: -1)
                            Spacer()
                            Text("🌿").font(.system(size: 28)).opacity(0.3)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                }
                .frame(height: 150)
                .padding(.horizontal, 20)

                // Explanation strip
                if showExplanation {
                    let isCorrect = selectedIdx != nil && q.choices[selectedIdx!] == q.correct
                    VStack(spacing: 2) {
                        Text(isCorrect ? "🎉 Correct!" : "❌ Not quite!")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(isCorrect ? Color(hex: "4ade80") : Color(hex: "f87171"))
                        Text("\(q.a) + \(q.b) = \(q.correct)")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(isCorrect ? Color(hex: "4ade80") : Color(hex: "f87171"))
                    }
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(isCorrect ? Color(hex: "0d2a10") : Color(hex: "2a0d0d"))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(isCorrect ? Jungle.correct.opacity(0.4) : Jungle.wrong.opacity(0.4), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 20)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
            }

            Spacer()

            // 2×2 answer grid
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                ForEach(Array(q.choices.enumerated()), id: \.offset) { idx, choice in
                    AnswerButton(
                        value: choice,
                        state: buttonState(for: idx, choice: choice),
                        onTap: { handleAnswer(idx: idx, choice: choice) }
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 30)
        }
    }

    private func buttonState(for idx: Int, choice: Int) -> AnswerButtonState {
        guard answered else { return .idle }
        if choice == q.correct { return .correct }
        if idx == selectedIdx { return .wrong }
        return .dimmed
    }

    private func handleAnswer(idx: Int, choice: Int) {
        guard !answered else { return }
        answered = true
        selectedIdx = idx
        withAnimation(.easeInOut(duration: 0.2)) { showExplanation = true }
        let isCorrect = choice == q.correct
        let newResults = results + [isCorrect]

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
            if current + 1 >= questions.count {
                onComplete(questions, newResults)
            } else {
                withAnimation {
                    current += 1
                    results = newResults
                    answered = false
                    selectedIdx = nil
                    showExplanation = false
                }
            }
        }
    }
}

enum AnswerButtonState { case idle, correct, wrong, dimmed }

struct AnswerButton: View {
    let value: Int
    let state: AnswerButtonState
    let onTap: () -> Void

    private var bg: Color {
        switch state {
        case .idle:    return Jungle.surface
        case .correct: return Jungle.correctBg
        case .wrong:   return Jungle.wrongBg
        case .dimmed:  return Jungle.bg
        }
    }

    private var border: Color {
        switch state {
        case .idle:    return Jungle.borderLight
        case .correct: return Jungle.correct
        case .wrong:   return Jungle.wrong
        case .dimmed:  return Jungle.border
        }
    }

    private var textColor: Color {
        switch state {
        case .idle:    return Jungle.accentBright
        case .correct: return Color(hex: "4ade80")
        case .wrong:   return Color(hex: "f87171")
        case .dimmed:  return Jungle.textDim
        }
    }

    var body: some View {
        Button(action: onTap) {
            Text("\(value)")
                .font(.custom("AvenirNext-Heavy", size: 30))
                .foregroundColor(textColor)
                .frame(maxWidth: .infinity)
                .frame(height: 80)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(bg)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(border, lineWidth: 2)
                        )
                )
                .scaleEffect(state == .correct ? 1.05 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: state)
        }
        .buttonStyle(.plain)
        .disabled(state != .idle)
    }
}
