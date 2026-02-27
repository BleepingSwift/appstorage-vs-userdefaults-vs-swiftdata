import SwiftUI
import SwiftData

struct FavoriteRecipesView: View {
    @Query(
        filter: #Predicate<Recipe> { $0.isFavorite },
        sort: \Recipe.title
    )
    private var favorites: [Recipe]

    var body: some View {
        List(favorites) { recipe in
            Text(recipe.title)
        }
        .overlay {
            if favorites.isEmpty {
                ContentUnavailableView("No Favorites", systemImage: "heart", description: Text("Tap a recipe to mark it as a favorite."))
            }
        }
        .navigationTitle("Favorites")
    }
}