import SwiftUI
import SwiftData

struct CalculatorView: View {
    @AppStorage("defaultMethod") private var defaultMethod = "V60"

    @State private var selectedMethod = "V60"
    @State private var coffeeWeight = "20"
    @State private var ratio = 15.0
    @State private var showSaveSheet = false
    @State private var showAlert = false

    let methods = ["V60", "Cold Brew", "French Press"]

    var coffeeGrams: Double {
        return Double(coffeeWeight) ?? 0
    }

    var isWeightValid: Bool {
        if let grams = Double(coffeeWeight) {
            return grams > 0 && grams <= 500
        }
        return false
    }

    var waterAmount: Double {
        return coffeeGrams * ratio
    }

    var body: some View {
        BrewPage {
            ScrollView {
                VStack(spacing: 22) {
                    VStack(spacing: 10) {
                        Image(systemName: "cup.and.saucer.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(BrewTheme.brown)

                        Text("Brew Calculator")
                            .font(.system(size: 32, weight: .bold, design: .serif))
                            .foregroundStyle(BrewTheme.darkBrown)

                        Text("Find your perfect coffee ratio")
                            .font(.subheadline)
                            .foregroundStyle(BrewTheme.secondary)
                    }
                    .padding(.top, 20)

                    VStack(alignment: .leading, spacing: 16) {
                        Text("Brewing Method")
                            .font(.headline)
                            .foregroundStyle(BrewTheme.darkBrown)

                        ForEach(methods, id: \.self) { method in
                            Button {
                                selectedMethod = method

                                switch method {
                                case "Cold Brew":
                                    ratio = 10
                                default:
                                    ratio = 15
                                }
                            } label: {
                                HStack {
                                    Text(method)
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                    Spacer()
                                    Image(systemName: selectedMethod == method ? "checkmark.circle.fill" : "circle")
                                }
                                .foregroundStyle(selectedMethod == method ? BrewTheme.brown : BrewTheme.secondary)
                                .padding(14)
                                .background(selectedMethod == method ? BrewTheme.softBrown : BrewTheme.background,
                                            in: RoundedRectangle(cornerRadius: 12))
                            }
                        }
                    }
                    .padding(20)
                    .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))

                    VStack(alignment: .leading, spacing: 18) {
                        Text("Coffee Weight")
                            .font(.headline)
                            .foregroundStyle(BrewTheme.darkBrown)

                        HStack {
                            TextField("Enter coffee weight", text: $coffeeWeight)
                                .keyboardType(.decimalPad)
                                .font(.title3)
                                .foregroundStyle(BrewTheme.darkBrown)
                            Text("grams")
                                .foregroundStyle(BrewTheme.secondary)
                        }
                        .padding(14)
                        .background(BrewTheme.background, in: RoundedRectangle(cornerRadius: 12))

                        if !isWeightValid {
                            Text("Please enter a weight between 1 and 500 grams.")
                                .font(.caption)
                                .foregroundStyle(.red)
                        }

                        HStack {
                            Text("Coffee Ratio")
                                .font(.headline)
                            Spacer()
                            Text("1:\(Int(ratio))")
                                .font(.headline)
                                .foregroundStyle(BrewTheme.brown)
                        }
                        .foregroundStyle(BrewTheme.darkBrown)

                        Slider(value: $ratio, in: 8...20, step: 1)
                            .tint(BrewTheme.brown)

                        HStack {
                            Text("Stronger")
                            Spacer()
                            Text("Lighter")
                        }
                        .font(.caption)
                        .foregroundStyle(BrewTheme.secondary)
                    }
                    .padding(20)
                    .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))

                    VStack(spacing: 12) {
                        Text("RECOMMENDED WATER")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .tracking(2)
                            .foregroundStyle(BrewTheme.softBrown)

                        if isWeightValid {
                            Text("\(waterAmount, specifier: "%.0f") ml")
                                .font(.system(size: 42, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                        } else {
                            Text("—")
                                .font(.system(size: 42, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                        }

                        Text("\(coffeeWeight)g coffee · 1:\(Int(ratio)) ratio")
                            .font(.subheadline)
                            .foregroundStyle(BrewTheme.softBrown)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(28)
                    .background(BrewTheme.brown, in: RoundedRectangle(cornerRadius: 20))

                    Button {
                        if isWeightValid {
                            showSaveSheet = true
                        } else {
                            showAlert = true
                        }
                    } label: {
                        Label("Save as Recipe", systemImage: "square.and.arrow.down")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding(16)
                    }
                    .background(BrewTheme.darkBrown, in: RoundedRectangle(cornerRadius: 16))
                    .foregroundStyle(.white)
                }
                .padding(24)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .navigationTitle("Calculator")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showSaveSheet) {
            RecipeFormView(startMethod: selectedMethod, startGrams: coffeeWeight, startRatio: ratio)
        }
        .alert(isPresented: $showAlert) {
            Alert(title: Text("Check the Weight"),
                  message: Text("Please enter a coffee weight between 1 and 500 grams first."),
                  dismissButton: .default(Text("OK")))
        }
        .onAppear {
            selectedMethod = defaultMethod
            if defaultMethod == "Cold Brew" {
                ratio = 10
            } else {
                ratio = 15
            }
        }
    }
}

#Preview {
    NavigationStack {
        CalculatorView()
    }
    .modelContainer(for: [Recipe.self, CoffeeSpot.self], inMemory: true)
}
