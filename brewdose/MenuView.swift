import SwiftUI

struct MenuView: View {
    @State private var cart: [String] = []
    @State private var showAlert = false
    @State private var alertMessage = ""

    let flavors = ["Classic", "Vanilla", "Caramel", "Hazelnut", "Coconut", "Chocolate"]

    func price(for flavor: String) -> Int {
        switch flavor {
        case "Classic":
            return 16
        case "Vanilla":
            return 19
        case "Caramel":
            return 19
        case "Hazelnut":
            return 19
        default:
            return 21
        }
    }

    func count(of flavor: String) -> Int {
        var number = 0
        for item in cart {
            if item == flavor {
                number += 1
            }
        }
        return number
    }

    var total: Int {
        var sum = 0
        for flavor in cart {
            sum += price(for: flavor)
        }
        return sum
    }

    var body: some View {
        BrewPage {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Cold Brew Menu")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(BrewTheme.darkBrown)

                    ForEach(flavors, id: \.self) { flavor in
                        HStack(spacing: 16) {
                            Image(systemName: "snowflake")
                                .font(.system(size: 22))
                                .foregroundStyle(BrewTheme.brown)
                                .frame(width: 50, height: 50)
                                .background(BrewTheme.softBrown, in: RoundedRectangle(cornerRadius: 14))

                            VStack(alignment: .leading, spacing: 5) {
                                Text("\(flavor) Cold Brew")
                                    .font(.headline)
                                    .foregroundStyle(BrewTheme.darkBrown)
                                Text("\(price(for: flavor)) AED")
                                    .font(.subheadline)
                                    .foregroundStyle(BrewTheme.secondary)
                            }

                            Spacer()

                            Button("Add") {
                                cart.append(flavor)
                            }
                            .fontWeight(.semibold)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(BrewTheme.brown, in: RoundedRectangle(cornerRadius: 12))
                            .foregroundStyle(.white)
                        }
                        .padding(15)
                        .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your Cart (\(cart.count))")
                            .font(.title2.bold())

                        Divider()

                        if cart.isEmpty {
                            Text("Your cart is empty.")
                                .foregroundStyle(BrewTheme.secondary)
                        }

                        ForEach(flavors, id: \.self) { flavor in
                            if count(of: flavor) > 0 {
                                HStack {
                                    Text("\(flavor) Cold Brew × \(count(of: flavor))")
                                    Spacer()
                                    Text("\(price(for: flavor) * count(of: flavor)) AED")
                                }
                            }
                        }

                        Divider()

                        HStack {
                            Text("Total")
                                .font(.headline)
                            Spacer()
                            Text("\(total) AED")
                                .font(.headline)
                                .foregroundStyle(BrewTheme.brown)
                        }

                        HStack(spacing: 12) {
                            Button {
                                checkout()
                            } label: {
                                Text("Checkout")
                                    .frame(maxWidth: .infinity)
                                    .padding(14)
                            }
                            .background(BrewTheme.brown, in: RoundedRectangle(cornerRadius: 14))
                            .foregroundStyle(.white)

                            Button {
                                cart = []
                            } label: {
                                Text("Clear")
                                    .frame(maxWidth: .infinity)
                                    .padding(14)
                            }
                            .background(BrewTheme.softBrown, in: RoundedRectangle(cornerRadius: 14))
                            .foregroundStyle(BrewTheme.brown)
                        }
                        .fontWeight(.semibold)
                    }
                    .foregroundStyle(BrewTheme.darkBrown)
                    .padding(20)
                    .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))
                }
                .padding(24)
            }
        }
        .navigationTitle("Menu")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            NotificationManager.requestPermission()
        }
        .alert(isPresented: $showAlert) {
            Alert(title: Text("Cold Brew"),
                  message: Text(alertMessage),
                  dismissButton: .default(Text("OK")))
        }
    }

    func checkout() {
        if cart.isEmpty {
            alertMessage = "Your cart is empty. Add a drink first."
            showAlert = true
            return
        }

        alertMessage = "Order placed! \(cart.count) drinks, total \(total) AED. Ready in about a minute."
        showAlert = true
        NotificationManager.scheduleOrderReady(seconds: 60, orderName: "Your cold brew order")
        cart = []
    }
}

#Preview {
    NavigationStack {
        MenuView()
    }
}
