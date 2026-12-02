import Foundation
import SwiftData
import CoreLocation


@Model
class CoffeeSpot {
    var name: String
    var kind: String
    var address: String
    var phone: String
    var latitude: Double
    var longitude: Double
    var notes: String

    
    @Relationship(deleteRule: .nullify, inverse: \Recipe.spot)
    var recipes: [Recipe] = []

    init(name: String, kind: String, address: String, phone: String, latitude: Double, longitude: Double, notes: String = "") {
        self.name = name
        self.kind = kind
        self.address = address
        self.phone = phone
        self.latitude = latitude
        self.longitude = longitude
        self.notes = notes
    }

    
    var coordinate: CLLocationCoordinate2D {
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    
    var iconName: String {
        if kind == "Bean Shop" {
            return "bag.fill"
        } else if kind == "Roastery" {
            return "flame.fill"
        }
        return "cup.and.saucer.fill"
    }
}
