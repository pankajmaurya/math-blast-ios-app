import SwiftUI

struct JungleBackground: View {
    var body: some View {
        ZStack {
            Jungle.bg.ignoresSafeArea()

            // Corner leaf accents
            VStack {
                HStack {
                    Text("🌿")
                        .font(.system(size: 60))
                        .opacity(0.12)
                        .rotationEffect(.degrees(-20))
                        .offset(x: -16, y: -16)
                    Spacer()
                    Text("🌴")
                        .font(.system(size: 50))
                        .opacity(0.10)
                        .offset(x: 10, y: -10)
                }
                Spacer()
                HStack {
                    Text("🌺")
                        .font(.system(size: 40))
                        .opacity(0.12)
                        .offset(x: -8, y: 8)
                    Spacer()
                    Text("🌿")
                        .font(.system(size: 55))
                        .opacity(0.10)
                        .scaleEffect(x: -1, y: 1)
                        .rotationEffect(.degrees(30))
                        .offset(x: 14, y: 14)
                }
            }
        }
    }
}

struct CardBackground: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(Jungle.surface)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Jungle.border, lineWidth: 1)
            )
    }
}

struct PrimaryButton: View {
    let title: String
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Text(icon).font(.system(size: 18))
                Text(title)
                    .font(.custom("", size: 17).weight(.heavy))
            }
            .foregroundColor(Jungle.text)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                LinearGradient(
                    colors: [Color(hex: "2d7a1f"), Color(hex: "1a4f10")],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                )
                .cornerRadius(16)
            )
        }
        .buttonStyle(.plain)
    }
}

struct SecondaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(Jungle.textMuted)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Jungle.border, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}
