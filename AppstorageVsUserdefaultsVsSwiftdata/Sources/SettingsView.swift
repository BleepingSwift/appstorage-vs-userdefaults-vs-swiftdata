import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("username") private var username = "Guest"
    @AppStorage("fontSize") private var fontSize = 16.0

    var body: some View {
        Form {
            Toggle("Dark Mode", isOn: $isDarkMode)

            TextField("Username", text: $username)

            Slider(value: $fontSize, in: 12...24, step: 1) {
                Text("Font Size: \(Int(fontSize))")
            }

            Section("Preview") {
                Text("Hello, \(username)!")
                    .font(.system(size: fontSize))
            }
        }
        .navigationTitle("Settings")
    }
}