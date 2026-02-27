import SwiftUI

struct AppStorageDemoView: View {
    var body: some View {
        List {
            Section("Settings") {
                NavigationLink("Settings View") {
                    SettingsView()
                }
            }

            Section("Theme") {
                NavigationLink("Theme Picker") {
                    ThemePickerView()
                }
            }
        }
        .navigationTitle("@AppStorage")
    }
}