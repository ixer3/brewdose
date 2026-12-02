
import SwiftUI
import Combine

struct TimerView: View {

    @State private var seconds = 300
    @State private var selectedMinutes = 5
    @State private var isRunning = false

    private let timer = Timer.publish(
        every: 1,
        on: .main,
        in: .common
    ).autoconnect()

    var body: some View {
        BrewPage {
            VStack(spacing: 28) {

                VStack(spacing: 8) {
                    Text("Brew Timer")
                        .font(.system(
                            size: 32,
                            weight: .bold,
                            design: .serif
                        ))
                        .foregroundStyle(
                            BrewTheme.darkBrown
                        )

                    Text("Every second makes a difference.")
                        .font(.subheadline)
                        .foregroundStyle(
                            BrewTheme.secondary
                        )
                }
                .padding(.top, 30)

                Spacer()

                ZStack {
                    Circle()
                        .stroke(
                            BrewTheme.softBrown,
                            lineWidth: 12
                        )

                    Circle()
                        .trim(
                            from: 0,
                            to: CGFloat(seconds) /
                                CGFloat(selectedMinutes * 60)
                        )
                        .stroke(
                            BrewTheme.brown,
                            style: StrokeStyle(
                                lineWidth: 12,
                                lineCap: .round
                            )
                        )
                        .rotationEffect(.degrees(-90))

                    VStack(spacing: 8) {
                        Text(timeString)
                            .font(.system(
                                size: 54,
                                weight: .medium,
                                design: .rounded
                            ))
                            .monospacedDigit()
                            .foregroundStyle(
                                BrewTheme.darkBrown
                            )

                        Text("REMAINING")
                            .font(.system(size: 11))
                            .tracking(2)
                            .foregroundStyle(
                                BrewTheme.secondary
                            )
                    }
                }
                .frame(width: 260, height: 260)

                Spacer()

                HStack(spacing: 12) {
                    ForEach([3, 5, 10, 15], id: \.self) {
                        minutes in

                        Button {
                            selectedMinutes = minutes
                            seconds = minutes * 60
                            isRunning = false
                        } label: {
                            Text("\(minutes) min")
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(
                                    selectedMinutes == minutes
                                    ? BrewTheme.brown
                                    : BrewTheme.card,
                                    in: RoundedRectangle(
                                        cornerRadius: 12
                                    )
                                )
                                .foregroundStyle(
                                    selectedMinutes == minutes
                                    ? .white
                                    : BrewTheme.brown
                                )
                        }
                    }
                }

                HStack(spacing: 12) {
                    Button {
                        if seconds == 0 {
                            seconds = selectedMinutes * 60
                        }
                        isRunning.toggle()
                    } label: {
                        Label(
                            isRunning ? "Pause" : "Start",
                            systemImage: isRunning
                                ? "pause.fill"
                                : "play.fill"
                        )
                        .frame(maxWidth: .infinity)
                        .padding(16)
                    }
                    .background(
                        BrewTheme.brown,
                        in: RoundedRectangle(cornerRadius: 16)
                    )
                    .foregroundStyle(.white)

                    Button {
                        isRunning = false
                        seconds = selectedMinutes * 60
                    } label: {
                        Label(
                            "Reset",
                            systemImage: "arrow.counterclockwise"
                        )
                        .frame(maxWidth: .infinity)
                        .padding(16)
                    }
                    .background(
                        BrewTheme.card,
                        in: RoundedRectangle(cornerRadius: 16)
                    )
                    .foregroundStyle(BrewTheme.brown)
                }
                .fontWeight(.semibold)
            }
            .padding(24)
            .onReceive(timer) { _ in
                if isRunning {
                    if seconds > 0 {
                        seconds -= 1
                    } else {
                        isRunning = false
                    }
                }
            }
        }
        .navigationTitle("Timer")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var timeString: String {
        String(
            format: "%02d:%02d",
            seconds / 60,
            seconds % 60
        )
    }
}

#Preview {
    NavigationStack {
        TimerView()
    }
}
