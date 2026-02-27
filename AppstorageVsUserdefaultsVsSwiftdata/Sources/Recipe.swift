import SwiftData
import Foundation

@Model
class Recipe {
    var title: String
    var ingredients: [String]
    var instructions: String
    var isFavorite: Bool
    var dateCreated: Date

    @Relationship(deleteRule: .cascade)
    var tags: [Tag]

    init(title: String, ingredients: [String], instructions: String) {
        self.title = title
        self.ingredients = ingredients
        self.instructions = instructions
        self.isFavorite = false
        self.dateCreated = Date()
        self.tags = []
    }
}

@Model
class Tag {
    var name: String

    init(name: String) {
        self.name = name
    }
}