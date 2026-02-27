import SwiftData
import Foundation

@Model
class JournalEntry {
    var text: String
    var date: Date
    var mood: String

    init(text: String, mood: String) {
        self.text = text
        self.date = Date()
        self.mood = mood
    }
}