import SwiftUI
import SwiftData

struct RecipeListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Recipe.dateCreated, order: .reverse) private var recipes: [Recipe]

    var body: some View {
        NavigationStack {
            List(recipes) { recipe in
                RecipeRow(recipe: recipe)
                    .swipeActions {
                        Button(role: .destructive) {
                            context.delete(recipe)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
            }
            .overlay {
                if recipes.isEmpty {
                    ContentUnavailableView("No Recipes", systemImage: "book", description: Text("Tap Add to create your first recipe."))
                }
            }
            .navigationTitle("Recipes")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    NavigationLink("Favorites") {
                        FavoriteRecipesView()
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add") {
                        let recipe = Recipe(
                            title: "New Recipe",
                            ingredients: [],
                            instructions: ""
                        )
                        context.insert(recipe)
                    }
                }
            }
        }
    }
}