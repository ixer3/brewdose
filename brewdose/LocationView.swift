
import SwiftUI
import MapKit

struct LocationView: View {

    @State private var position: MapCameraPosition =
        .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(
                    latitude: 25.5653,
                    longitude: 55.5552
                ),
                span: MKCoordinateSpan(
                    latitudeDelta: 0.015,
                    longitudeDelta: 0.015
                )
            )
        )

    var body: some View {
        BrewPage {
            VStack(spacing: 20) {

                Text("Our Location")
                    .font(.system(
                        size: 32,
                        weight: .bold,
                        design: .serif
                    ))
                    .foregroundStyle(BrewTheme.darkBrown)

                Text("Al Salamah 3, Umm Al Quwain")
                    .font(.subheadline)
                    .foregroundStyle(BrewTheme.secondary)

                Map(position: $position) {
                    Marker(
                        "Brew Dose",
                        coordinate: CLLocationCoordinate2D(
                            latitude: 25.5653,
                            longitude: 55.5552
                        )
                    )
                    .tint(BrewTheme.brown)
                }
                .clipShape(
                    RoundedRectangle(cornerRadius: 20)
                )

                Label(
                    "Al Salamah 3, Umm Al Quwain, UAE",
                    systemImage: "mappin.circle.fill"
                )
                .font(.subheadline)
                .foregroundStyle(BrewTheme.brown)
            }
            .padding(24)
        }
        .navigationTitle("Location")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        LocationView()
    }
}
