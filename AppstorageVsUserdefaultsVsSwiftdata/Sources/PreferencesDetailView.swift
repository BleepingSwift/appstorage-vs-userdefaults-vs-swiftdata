import SwiftUI

struct PreferencesDetailView: View {
    private let manager = PreferencesManager()
    @State private var preferences: UserPreferences

    init() {
        let manager = PreferencesManager()
        _preferences = State(initialValue: manager.load())
    }

    var body: some View {
        Form {
            Toggle("Notifications", isOn: $preferences.notificationsEnabled)

            DatePicker("Reminder Time", selection: $preferences.dailyReminderTime, displayedComponents: .hourAndMinute)

            Section("Categories") {
                ForEach(preferences.preferredCategories, id: \.self) { category in
                    Text(category)
                }

                Button("Add Sample Categories") {
                    preferences.preferredCategories = ["Technology", "Health", "Travel"]
                }
            }

            Section {
                Button("Save Preferences") {
                    manager.save(preferences)
                }
            }
        }
        .navigationTitle("Preferences")
    }
}