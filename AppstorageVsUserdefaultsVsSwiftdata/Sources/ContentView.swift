import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("AppStorage", systemImage: "gearshape") {
                NavigationStack {
                    AppStorageDemoView()
                }
            }

            Tab("UserDefaults", systemImage: "archivebox") {
                NavigationStack {
                    UserDefaultsDemoView()
                }
            }

            Tab("SwiftData", systemImage: "cylinder.split.1x2") {
                RecipeListView()
            }

            Tab("Combined", systemImage: "square.stack.3d.up") {
                JournalView()
            }
        }
    }
}