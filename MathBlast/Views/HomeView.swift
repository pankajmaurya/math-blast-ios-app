import SwiftUI

struct HomeView: View {
    @ObservedObject var store: ProgressStore
    let onStart: (Bool) -> Void   // passes isEasy
    let onProgress: () -> Void

    @State private var easyMode: Bool = true

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // Header
                VStack(spacing: 4) {
                    Text("🦁")
                        .font(.system(size: 56))
                    Text("MathBlast")
                        .font(.custom("AvenirNext-Heavy", size: 34))
                        .foregroundColor(Jungle.accentBright)
                    Text("Jungle Addition · Grade 1")
                        .font(.system(size: 13))
                        .foregroundColor(Jungle.textMuted)
                }
                .padding(.top, 20)

                // Difficulty toggle
                VStack(alignment: .leading, spacing: 10) {
                    Text("DIFFICULTY")
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundColor(Jungle.textMuted)
                        .kerning(1.2)

                    HStack(spacing: 8) {
                        DifficultyButton(
                            title: "Easy",
                            subtitle: "No carrying",
                            icon: "🐣",
                            selected: easyMode
                        ) { easyMode = true }

                        DifficultyButton(
                            title: "Standard",
                            subtitle: "With carrying",
                            icon: "🦁",
                            selected: !easyMode
                        ) { easyMode = false }
                    }
                }
                .padding(14)
                .background(CardBackground())
                .padding(.horizontal, 20)

                // Progress card
                VStack(alignment: .leading, spacing: 12) {
                    Text("YOUR PROGRESS")
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundColor(Jungle.textMuted)
                        .kerning(1.2)

                    HStack(spacing: 8) {
                        StatTile(value: "\(store.totalSessions)", label: "Sessions")
                        StatTile(value: "\(store.totalQuestions)", label: "Questions")
                        StatTile(value: "\(Int(store.overallAccuracy))%", label: "Accuracy")
                    }

                    VStack(spacing: 4) {
                        HStack {
                            Text("Accuracy").font(.system(size: 11)).foregroundColor(Jungle.textMuted)
                            Spacer()
                            Text("\(Int(store.overallAccuracy))%").font(.system(size: 11, weight: .semibold)).foregroundColor(Jungle.textMuted)
                        }
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 99)
                                    .fill(Jungle.bg)
                                    .frame(height: 6)
                                RoundedRectangle(cornerRadius: 99)
                                    .fill(LinearGradient(colors: [Jungle.accentDim, Jungle.accentBright], startPoint: .leading, endPoint: .trailing))
                                    .frame(width: geo.size.width * CGFloat(store.overallAccuracy / 100), height: 6)
                                    .animation(.easeOut(duration: 0.6), value: store.overallAccuracy)
                            }
                        }
                        .frame(height: 6)
                    }
                }
                .padding(14)
                .background(CardBackground())
                .padding(.horizontal, 20)

                // Buttons
                VStack(spacing: 10) {
                    PrimaryButton(title: "Start Session", icon: easyMode ? "🐣" : "🌴") {
                        onStart(easyMode)
                    }
                    SecondaryButton(title: "View full progress →", action: onProgress)
                }
                .padding(.horizontal, 20)
            }
            .padding(.bottom, 30)
        }
    }
}

struct DifficultyButton: View {
    let title: String
    let subtitle: String
    let icon: String
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(icon).font(.system(size: 22))
                Text(title)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(selected ? Jungle.accentBright : Jungle.textMuted)
                Text(subtitle)
                    .font(.system(size: 10))
                    .foregroundColor(selected ? Jungle.textMuted : Jungle.textDim)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(selected ? Jungle.accentDim.opacity(0.3) : Jungle.bg)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(selected ? Jungle.accentBright : Jungle.border, lineWidth: selected ? 1.5 : 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

struct StatTile: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 3) {
            Text(value)
                .font(.custom("AvenirNext-Heavy", size: 24))
                .foregroundColor(Jungle.accentBright)
            Text(label)
                .font(.system(size: 9))
                .foregroundColor(Jungle.textDim)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Jungle.bg)
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(Jungle.border, lineWidth: 1))
        )
    }
}
