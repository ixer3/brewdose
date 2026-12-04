import SwiftUI
import SwiftData

struct RecipeFormView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Query private var recipes: [Recipe]

    var startMethod = "V60"
    var startGrams = "20"
    var startRatio = 15.0

    @State private var name = ""
    @State private var method = "V60"
    @State private var coffeeGrams = 20.0
    @State private var ratio = 15.0
    @State private var isFavorite = false
    @State private var notes = ""

    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var isSetUp = false

    let methods = ["V60", "Cold Brew", "French Press"]
    let ratios: [Double] = [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20]

    var body: some View {
        NavigationStack {
            BrewPage {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Recipe")
                                .font(.headline)
                                .foregroundStyle(BrewTheme.darkBrown)

                            TextField("Recipe name", text: $name)
                                .padding(14)
                                .background(BrewTheme.background, in: RoundedRectangle(cornerRadius: 12))
                            if name.isEmpty {
                                Text("Please enter a recipe name.")
                                    .font(.caption)
                                    .foregroundStyle(.red)
                            }

                            HStack {
                                Text("Method")
                                    .foregroundStyle(BrewTheme.darkBrown)
                                Spacer()
                                Picker("Method", selection: $method) {
                                    ForEach(methods, id: \.self) { method in
                                        Text(method).tag(method)
                                    }
                                }
                                .tint(BrewTheme.brown)
                            }

                            Toggle("Favourite", isOn: $isFavorite)
                                .foregroundStyle(BrewTheme.darkBrown)
                                .tint(BrewTheme.brown)
                        }
                        .padding(20)
                        .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))

                        VStack(alignment: .leading, spacing: 16) {
                            Text("Dose")
                                .font(.headline)
                                .foregroundStyle(BrewTheme.darkBrown)

                            Text("Coffee: \(Int(coffeeGrams)) g")
                                .foregroundStyle(BrewTheme.darkBrown)
                            Slider(value: $coffeeGrams, in: 1...100, step: 1)
                                .tint(BrewTheme.brown)

                            HStack {
                                Text("Ratio")
                                    .foregroundStyle(BrewTheme.darkBrown)
                                Spacer()
                                Picker("Ratio", selection: $ratio) {
                                    ForEach(ratios, id: \.self) { value in
                                        Text("1:\(Int(value))").tag(value)
                                    }
                                }
                                .tint(BrewTheme.brown)
                            }

                            Text("Water: \(Int(coffeeGrams * ratio)) ml")
                                .font(.headline)
                                .foregroundStyle(BrewTheme.brown)
                        }
                        .padding(20)
                        .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))

                        VStack(alignment: .leading, spacing: 16) {
                            Text("Notes")
                                .font(.headline)
                                .foregroundStyle(BrewTheme.darkBrown)

                            TextField("Notes", text: $notes)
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
            .navigationTitle("New Recipe")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveRecipe()
                    }
                }
            }
            .alert(isPresented: $showAlert) {
                Alert(title: Text("Can't Save Recipe"),
                      message: Text(alertMessage),
                      dismissButton: .default(Text("OK")))
            }
            .onAppear {
                if !isSetUp {
                    method = startMethod
                    coffeeGrams = Double(startGrams) ?? 20
                    ratio = startRatio
                    isSetUp = true
                }
            }
        }
    }

    func saveRecipe() {
        if name.isEmpty {
            alertMessage = "Please enter a recipe name."
            showAlert = true
            return
        }

        for recipe in recipes {
            if recipe.name.lowercased() == name.lowercased() {
                alertMessage = "You already have a recipe called \"\(name)\"."
                showAlert = true
                return
            }
        }

        let newRecipe = Recipe(name: name,
                               method: method,
                               coffeeGrams: coffeeGrams,
                               ratio: ratio,
                               notes: notes)
        newRecipe.isFavorite = isFavorite
        modelContext.insert(newRecipe)

        dismiss()
    }
}

#Preview {
    RecipeFormView()
        .modelContainer(for: [Recipe.self, CoffeeSpot.self], inMemory: true)
}
