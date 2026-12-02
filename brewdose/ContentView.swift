
import SwiftUI

struct ContentView: View {

    var body: some View {
        NavigationStack {
            BrewPage {
                VStack(spacing: 0) {

                    HStack {
                        Text("BREW DOSE")
                            .font(.system(
                                size: 13,
                                weight: .semibold,
                                design: .rounded
                            ))
                            .tracking(3)

                        Spacer()

                        Image(systemName: "cup.and.saucer")
                            .font(.title3)
                    }
                    .foregroundStyle(BrewTheme.brown)

                    Spacer()

                    VStack(spacing: 12) {
                        Image(systemName: "cup.and.saucer.fill")
                            .font(.system(size: 55))
                            .foregroundStyle(BrewTheme.brown)

                        Text("Brew Dose")
                            .font(.system(
                                size: 38,
                                weight: .bold,
                                design: .serif
                            ))
                            .foregroundStyle(
                                BrewTheme.darkBrown
                            )

                        Text("Your perfect cup starts here.")
                            .font(.subheadline)
                            .foregroundStyle(
                                BrewTheme.secondary
                            )
                    }

                    Spacer()

                    VStack(spacing: 14) {

                        NavigationLink {
                            CalculatorView()
                        } label: {
                            menuCard(
                                "Brew Calculator",
                                subtitle: "Find your ideal coffee ratio",
                                icon: "scalemass"
                            )
                        }

                        NavigationLink {
                            TimerView()
                        } label: {
                            menuCard(
                                "Brew Timer",
                                subtitle: "Perfect timing for every brew",
                                icon: "timer"
                            )
                        }

                        NavigationLink {
                            RecipesView()
                        } label: {
                            menuCard(
                                "My Recipes",
                                subtitle: "Explore your favorite recipes",
                                icon: "book.closed"
                            )
                        }

                        NavigationLink {
                            LocationView()
                        } label: {
                            menuCard(
                                "Our Location",
                                subtitle: "Umm Al Quwain · Al Salamah",
                                icon: "mappin.and.ellipse"
                            )
                        }
                    }

                    Spacer()

                    Text("CRAFT YOUR PERFECT BREW")
                        .font(.system(size: 10, weight: .medium))
                        .tracking(2)
                        .foregroundStyle(
                            BrewTheme.secondary
                        )
                }
                .padding(24)
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .tint(BrewTheme.brown)
    }

    private func menuCard(
        _ title: String,
        subtitle: String,
        icon: String
    ) -> some View {

        HStack(spacing: 16) {

            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundStyle(BrewTheme.brown)
                .frame(width: 50, height: 50)
                .background(
                    BrewTheme.softBrown,
                    in: RoundedRectangle(cornerRadius: 14)
                )

            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.system(
                        size: 17,
                        weight: .semibold
                    ))
                    .foregroundStyle(
                        BrewTheme.darkBrown
                    )

                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundStyle(
                        BrewTheme.secondary
                    )
            }

            Spacer(minLength: 0)

            Image(systemName: "chevron.right")
                .font(.system(
                    size: 13,
                    weight: .semibold
                ))
                .foregroundStyle(
                    BrewTheme.secondary
                )
        }
        .padding(15)
        .background(
            BrewTheme.card,
            in: RoundedRectangle(cornerRadius: 20)
        )
    }
}

#Preview {
    ContentView()
}
