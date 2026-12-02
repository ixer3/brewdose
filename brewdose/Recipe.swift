import Foundation
import SwiftData


@Model
class Recipe {
    var name: String
    var method: String
    var coffeeGrams: Double
    var ratio: Double
    var brewMinutes: Int
    var notes: String
    var isFavorite: Bool
    var createdAt: Date

    
    var spot: CoffeeSpot?

    init(name: String, method: String, coffeeGrams: Double, ratio: Double, brewMinutes: Int, notes: String = "") {
        self.name = name
        self.method = method
        self.coffeeGrams = coffeeGrams
        self.ratio = ratio
        self.brewMinutes = brewMinutes
        self.notes = notes
        self.isFavorite = false
        self.createdAt = Date()
    }

   
    var waterMl: Double {
        return coffeeGrams * ratio
    }

    
    var iconName: String {
        if method == "Cold Brew" {
            return "snowflake"
        } else if method == "French Press" {
            return "cup.and.saucer.fill"
        }
        return "drop.fill"
    }
}
