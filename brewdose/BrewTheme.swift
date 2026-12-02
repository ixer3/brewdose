import SwiftUI

enum BrewTheme {
    static let background = Color(
        red: 0.969, green: 0.941, blue: 0.902
    )

    static let brown = Color(
        red: 0.455, green: 0.318, blue: 0.235
    )

    static let darkBrown = Color(
        red: 0.286, green: 0.204, blue: 0.157
    )

    static let secondary = Color(
        red: 0.541, green: 0.459, blue: 0.400
    )

    static let card = Color.white
    static let softBrown = Color(
        red: 0.941, green: 0.898, blue: 0.847
    )
}

struct BrewPage<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        ZStack {
            BrewTheme.background
                .ignoresSafeArea()

            content
        }
        .toolbarBackground(
            BrewTheme.background,
            for: .navigationBar
        )
    }
}

