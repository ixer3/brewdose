import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext

    @AppStorage("didAddSampleData") private var didAddSampleData = false

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            NavigationStack {
                RecipesView()
            }
            .tabItem {
                Label("Recipes", systemImage: "book.closed.fill")
            }

            NavigationStack {
                LocationView()
            }
            .tabItem {
                Label("Map", systemImage: "map.fill")
            }

            NavigationStack {
                SettingsView()
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape.fill")
            }
        }
        .tint(BrewTheme.brown)
        .onAppear {
            if !didAddSampleData {
                SampleData.add(to: modelContext)
                didAddSampleData = true
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Recipe.self, CoffeeSpot.self], inMemory: true)
}
