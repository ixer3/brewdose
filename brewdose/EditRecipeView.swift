import SwiftUI
import SwiftData

struct EditRecipeView: View {
    @Bindable var recipe: Recipe

    let methods = ["V60", "Cold Brew", "French Press"]
    let ratios: [Double] = [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20]

    var body: some View {
        BrewPage {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Recipe")
                            .font(.headline)
                            .foregroundStyle(BrewTheme.darkBrown)

                        TextField("Recipe name", text: $recipe.name)
                            .padding(14)
                            .background(BrewTheme.background, in: RoundedRectangle(cornerRadius: 12))
                        if recipe.name.isEmpty {
                            Text("Please enter a recipe name.")
                                .font(.caption)
                                .foregroundStyle(.red)
                        }

                        HStack {
                            Text("Method")
                                .foregroundStyle(BrewTheme.darkBrown)
                            Spacer()
                            Picker("Method", selection: $recipe.method) {
                                ForEach(methods, id: \.self) { method in
                                    Text(method).tag(method)
                                }
                            }
                            .tint(BrewTheme.brown)
                        }

                        Toggle("Favourite", isOn: $recipe.isFavorite)
                            .foregroundStyle(BrewTheme.darkBrown)
                            .tint(BrewTheme.brown)
                    }
                    .padding(20)
                    .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))

                    VStack(alignment: .leading, spacing: 16) {
                        Text("Dose")
                            .font(.headline)
                            .foregroundStyle(BrewTheme.darkBrown)

                        Text("Coffee: \(Int(recipe.coffeeGrams)) g")
                            .foregroundStyle(BrewTheme.darkBrown)
                        Slider(value: $recipe.coffeeGrams, in: 1...100, step: 1)
                            .tint(BrewTheme.brown)

                        HStack {
                            Text("Ratio")
                                .foregroundStyle(BrewTheme.darkBrown)
                            Spacer()
                            Picker("Ratio", selection: $recipe.ratio) {
                                ForEach(ratios, id: \.self) { value in
                                    Text("1:\(Int(value))").tag(value)
                                }
                            }
                            .tint(BrewTheme.brown)
                        }

                        Text("Water: \(Int(recipe.waterMl)) ml")
                            .font(.headline)
                            .foregroundStyle(BrewTheme.brown)
                    }
                    .padding(20)
                    .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))

                    VStack(alignment: .leading, spacing: 16) {
                        Text("Notes")
                            .font(.headline)
                            .foregroundStyle(BrewTheme.darkBrown)

                        TextField("Notes", text: $recipe.notes)
                            .padding(14)
                            .background(BrewTheme.background, in: RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(20)
                    .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))
                }
                .padding(24)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .navigationTitle("Edit Recipe")
        .navigationBarTitleDisplayMode(.inline)
    }
}
