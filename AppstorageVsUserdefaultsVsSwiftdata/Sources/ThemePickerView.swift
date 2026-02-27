import SwiftUI

enum AppTheme: String {
    case system
    case light
    case dark
}

struct ThemePickerView: View {
    @AppStorage("selectedTheme") private var selectedTheme: AppTheme = .system

    var body: some View {
        Form {
            Picker("Theme", selection: $selectedTheme) {
                Text("System").tag(AppTheme.system)
                Text("Light").tag(AppTheme.light)
                Text("Dark").tag(AppTheme.dark)
            }
            .pickerStyle(.inline)

            Section("Current Selection") {
                Text("Active theme: \(selectedTheme.rawValue.capitalized)")
            }
        }
        .navigationTitle("Theme")
    }
}