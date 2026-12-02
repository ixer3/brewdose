import Foundation
import SwiftData


struct SampleData {
    static func add(to context: ModelContext) {
        let brewDose = CoffeeSpot(name: "Brew Dose",
                                  kind: "Café",
                                  address: "Al Salamah 3, Umm Al Quwain, UAE",
                                  phone: "",
                                  latitude: 25.5653,
                                  longitude: 55.5552,
                                  notes: "Our home café.")

        let coldBrew = Recipe(name: "Cold Brew", method: "Cold Brew", coffeeGrams: 60, ratio: 10,
                              brewMinutes: 720, notes: "Steep in the fridge for 12–24 hours, then strain.")
        let pourOver = Recipe(name: "V60 Pour Over", method: "V60", coffeeGrams: 20, ratio: 15,
                              brewMinutes: 3, notes: "Bloom with 40 ml for 30 seconds, then pour slowly.")
        let frenchPress = Recipe(name: "French Press", method: "French Press", coffeeGrams: 30, ratio: 15,
                                 brewMinutes: 4, notes: "Coarse grind. Press down gently after 4 minutes.")

        context.insert(brewDose)
        context.insert(coldBrew)
        context.insert(pourOver)
        context.insert(frenchPress)

        
        pourOver.spot = brewDose
    }
}
