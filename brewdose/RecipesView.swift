
import SwiftUI

struct RecipesView: View {
    var body: some View {
        BrewPage {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    Text("Coffee Recipes")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(BrewTheme.darkBrown)

                    recipeCard(
                        "Cold Brew",
                        coffee: "60g",
                        water: "600ml",
                        time: "12–24 hours"
                    )

                    recipeCard(
                        "V60 Pour Over",
                        coffee: "20g",
                        water: "300ml",
                        time: "2–3 minutes"
                    )

                    recipeCard(
                        "French Press",
                        coffee: "30g",
                        water: "450ml",
                        time: "4 minutes"
                    )
                }
                .padding(24)
            }
        }
        .navigationTitle("Recipes")
    }

    func recipeCard(
        _ name: String,
        coffee: String,
        water: String,
        time: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(name)
                .font(.title2.bold())

            Divider()

            Text("Coffee: \(coffee)")
            Text("Water: \(water)")
            Text("Brew Time: \(time)")
        }
        .foregroundStyle(BrewTheme.darkBrown)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(
            BrewTheme.card,
            in: RoundedRectangle(cornerRadius: 20)
        )
    }
}

#Preview {
    NavigationStack {
        RecipesView()
    }
}

