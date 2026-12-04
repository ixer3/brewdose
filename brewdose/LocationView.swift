import SwiftUI
import SwiftData
import MapKit

struct LocationView: View {
    @Query private var spots: [CoffeeSpot]

    @ObservedObject var locationManager = LocationManager()

    @AppStorage("mapStyle") private var mapStyle = "Standard"

    let styles = ["Standard", "Hybrid"]

    var body: some View {
        BrewPage {
            VStack(spacing: 16) {
                HStack {
                    Text("Map style")
                        .foregroundStyle(BrewTheme.darkBrown)
                    Spacer()
                    Picker("Map style", selection: $mapStyle) {
                        ForEach(styles, id: \.self) { style in
                            Text(style).tag(style)
                        }
                    }
                    .tint(BrewTheme.brown)
                }
                .padding(14)
                .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 16))

                Map(interactionModes: .all) {
                    ForEach(spots) { spot in
                        Annotation(spot.name, coordinate: spot.coordinate, anchor: .bottom) {
                            Image(systemName: spot.iconName)
                                .foregroundStyle(.white)
                                .padding(8)
                                .background(BrewTheme.brown)
                                .cornerRadius(20)
                        }
                    }
                }
                .mapStyle(mapStyle == "Hybrid"
                          ? .hybrid(elevation: .flat, pointsOfInterest: .including([.cafe]))
                          : .standard(elevation: .realistic, pointsOfInterest: .including([.cafe])))
                .mapControls {
                    MapPitchToggle()
                    MapUserLocationButton()
                    MapCompass()
                }
                .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            .padding(24)
        }
        .navigationTitle("Coffee Map")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            locationManager.requestPermission()
        }
    }
}

#Preview {
    NavigationStack {
        LocationView()
    }
    .modelContainer(for: [Recipe.self, CoffeeSpot.self], inMemory: true)
}
