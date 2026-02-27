import SwiftUI

struct UserDefaultsDemoView: View {
    @State private var hasCompletedOnboarding = UserDefaults.standard.bool(forKey: "hasCompletedOnboarding")
    @State private var highScore = UserDefaults.standard.integer(forKey: "highScore")
    @State private var favoriteLanguages = UserDefaults.standard.stringArray(forKey: "favoriteLanguages") ?? []

    var body: some View {
        Form {
            Section("Simple Values") {
                Toggle("Completed Onboarding", isOn: $hasCompletedOnboarding)
                    .onChange(of: hasCompletedOnboarding) { _, newValue in
                        UserDefaults.standard.set(newValue, forKey: "hasCompletedOnboarding")
                    }

                Stepper("High Score: \(highScore)", value: $highScore, in: 0...1000, step: 10)
                    .onChange(of: highScore) { _, newValue in
                        UserDefaults.standard.set(newValue, forKey: "highScore")
                    }
            }

            Section("String Array") {
                ForEach(favoriteLanguages, id: \.self) { language in
                    Text(language)
                }

                Button("Reset Languages") {
                    favoriteLanguages = ["Swift", "Kotlin"]
                    UserDefaults.standard.set(favoriteLanguages, forKey: "favoriteLanguages")
                }
            }

            Section("Codable Object") {
                NavigationLink("User Preferences") {
                    PreferencesDetailView()
                }
            }
        }
        .navigationTitle("UserDefaults")
    }
}