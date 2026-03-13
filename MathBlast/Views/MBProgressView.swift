import SwiftUI

struct MBProgressView: View {
    @ObservedObject var store: ProgressStore
    let onBack: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // Title
                HStack {
                    Text("📊 All Progress")
                        .font(.custom("AvenirNext-Heavy", size: 22))
                        .foregroundColor(Jungle.text)
                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)

                // Big 3 stats
                HStack(spacing: 10) {
                    BigStatTile(icon: "🎯", value: "\(store.totalSessions)", label: "Sessions")
                    BigStatTile(icon: "🔢", value: "\(store.totalQuestions)", label: "Questions")
                    BigStatTile(icon: "⭐", value: "\(Int(store.overallAccuracy))%", label: "Accuracy")
                }
                .padding(.horizontal, 20)

                // Section header
                HStack {
                    Text("SESSION HISTORY")
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundColor(Jungle.textMuted)
                        .kerning(1.2)
                    Spacer()
                }
                .padding(.horizontal, 20)

                if store.history.isEmpty {
                    Text("No sessions yet — start one!")
                        .font(.system(size: 13))
                        .foregroundColor(Jungle.textMuted)
                        .padding(.vertical, 30)
                } else {
                    VStack(spacing: 8) {
                        ForEach(store.history.reversed()) { session in
                            SessionRow(session: session)
                        }
                    }
                    .padding(.horizontal, 20)
                }

                SecondaryButton(title: "← Back to Home", action: onBack)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
            }
        }
    }
}

struct BigStatTile: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Text(icon).font(.system(size: 18))
            Text(value)
                .font(.custom("AvenirNext-Heavy", size: 20))
                .foregroundColor(Jungle.accentBright)
            Text(label)
                .font(.system(size: 9))
                .foregroundColor(Jungle.textDim)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Jungle.surface)
                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Jungle.border, lineWidth: 1))
        )
    }
}

struct SessionRow: View {
    let session: SessionResult

    private var accuracyColor: Color {
        switch session.accuracy {
        case 80...: return Color(hex: "4ade80")
        case 50...: return Jungle.gold
        default:    return Color(hex: "f87171")
        }
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(session.formattedDate)
                    .font(.system(size: 10))
                    .foregroundColor(Jungle.textMuted)
                Text("\(session.correct) / \(session.total)")
                    .font(.custom("AvenirNext-Heavy", size: 16))
                    .foregroundColor(Jungle.text)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 3) {
                Text("\(Int(session.accuracy))%")
                    .font(.custom("AvenirNext-Heavy", size: 14))
                    .foregroundColor(accuracyColor)
                HStack(spacing: 2) {
                    ForEach(1...4, id: \.self) { i in
                        Text(i <= session.stars ? "★" : "☆")
                            .font(.system(size: 11))
                            .foregroundColor(i <= session.stars ? Jungle.gold : Jungle.border)
                    }
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(CardBackground())
    }
}
