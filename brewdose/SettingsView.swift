import SwiftUI

struct SettingsView: View {
    @AppStorage("userName") private var userName = ""
    @AppStorage("defaultMethod") private var defaultMethod = "V60"
    @AppStorage("mapStyle") private var mapStyle = "Standard"

    let methods = ["V60", "Cold Brew", "French Press"]
    let styles = ["Standard", "Hybrid"]

    var body: some View {
        BrewPage {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Settings")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(BrewTheme.darkBrown)

                    VStack(alignment: .leading, spacing: 16) {
                        Text("Profile")
                            .font(.headline)
                            .foregroundStyle(BrewTheme.darkBrown)

                        TextField("Your name", text: $userName)
                            .padding(14)
                            .background(BrewTheme.background, in: RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(20)
                    .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))

                    VStack(alignment: .leading, spacing: 16) {
                        Text("Brewing")
                            .font(.headline)
                            .foregroundStyle(BrewTheme.darkBrown)

                        HStack {
                            Text("Default method")
                                .foregroundStyle(BrewTheme.darkBrown)
                            Spacer()
                            Picker("Default method", selection: $defaultMethod) {
                                ForEach(methods, id: \.self) { method in
                                    Text(method).tag(method)
                                }
                            }
                            .tint(BrewTheme.brown)
                        }
                    }
                    .padding(20)
                    .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))

                    VStack(alignment: .leading, spacing: 16) {
                        Text("Map")
                            .font(.headline)
                            .foregroundStyle(BrewTheme.darkBrown)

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
                    }
                    .padding(20)
                    .background(BrewTheme.card, in: RoundedRectangle(cornerRadius: 20))
                }
                .padding(24)
            }
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
