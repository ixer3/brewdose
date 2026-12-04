import SwiftUI
import SwiftData

struct RecipesView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var recipes: [Recipe]

    @State private var searchText = ""
    @State private var showAddSheet = false

    var filteredRecipes: [Recipe] {
        if searchText.isEmpty {
            return recipes
        }
        var result: [Recipe] = []
        for recipe in recipes {
            if recipe.name.lowercased().contains(searchText.lowercased()) {
                result.append(recipe)
            }
        }
        return result
    }

    var body: some View {
        BrewPage {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Coffee Recipes")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(BrewTheme.darkBrown)

                    TextField("Search recipes", text: $searchText)
                        .padding(14)
                        .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 12))

                    ForEach(filteredRecipes) { recipe in
                        HStack {
                            NavigationLink {
                                EditRecipeView(recipe: recipe)
                            } label: {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text(recipe.name)
                                        .font(.title2.bold())

                                    Divider()

                                    Text("Method: \(recipe.method)")
                                    Text("Coffee: \(Int(recipe.coffeeGrams)) g")
                                    Text("Water: \(Int(recipe.waterMl)) ml")
                                    Text("Ratio: 1:\(Int(recipe.ratio))")
                                }
                                .foregroundStyle(BrewTheme.darkBrown)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }

                            Button {
                                modelContext.delete(recipe)
                            } label: {
                                Image(systemName: "trash")
                                    .foregroundStyle(.red)
                            }
                        }
                        .padding(20)
                        .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))
                    }
                }
                .padding(24)
            }
        }
        .navigationTitle("Recipes")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showAddSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showAddSheet) {
            RecipeFormView()
        }
    }
}

#Preview {
    NavigationStack {
        RecipesView()
    }
    .modelContainer(for: [Recipe.self, CoffeeSpot.self], inMemory: true)
}
