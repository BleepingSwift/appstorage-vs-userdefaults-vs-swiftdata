import Foundation

struct UserPreferences: Codable {
    var notificationsEnabled: Bool
    var dailyReminderTime: Date
    var preferredCategories: [String]
}

class PreferencesManager {
    private let key = "userPreferences"

    func save(_ preferences: UserPreferences) {
        if let data = try? JSONEncoder().encode(preferences) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    func load() -> UserPreferences {
        guard let data = UserDefaults.standard.data(forKey: key),
              let preferences = try? JSONDecoder().decode(UserPreferences.self, from: data) else {
            return UserPreferences(
                notificationsEnabled: true,
                dailyReminderTime: Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: Date())!,
                preferredCategories: []
            )
        }
        return preferences
    }
}