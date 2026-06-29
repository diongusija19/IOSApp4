import Foundation

enum RecipeFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case favorites = "Favorites"
    case planned = "Planned"

    var id: String { rawValue }
}

/// The view model centralizes filtering and persistence so views stay declarative.
final class RecipeBoardViewModel: ObservableObject {
    @Published var recipes: [Recipe]
    @Published var selectedCategory: Recipe.Category?
    @Published var selectedFilter: RecipeFilter = .all
    @Published var searchText = ""
    @Published private(set) var favoriteIDs: Set<UUID>
    @Published private(set) var plannedIDs: Set<UUID>
    @Published private var notes: [UUID: String]

    private let store: RecipeStore

    init(store: RecipeStore = RecipeStore()) {
        self.store = store
        self.recipes = RecipeLibrary.recipes
        self.favoriteIDs = store.loadFavorites()
        self.plannedIDs = store.loadPlannedRecipes()
        self.notes = store.loadNotes()
    }

    var filteredRecipes: [Recipe] {
        recipes.filter { recipe in
            let categoryMatches = selectedCategory == nil || recipe.category == selectedCategory
            let filterMatches: Bool

            switch selectedFilter {
            case .all:
                filterMatches = true
            case .favorites:
                filterMatches = favoriteIDs.contains(recipe.id)
            case .planned:
                filterMatches = plannedIDs.contains(recipe.id)
            }

            let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
            let searchMatches = query.isEmpty
                || recipe.name.localizedCaseInsensitiveContains(query)
                || recipe.summary.localizedCaseInsensitiveContains(query)
                || recipe.ingredients.contains { $0.localizedCaseInsensitiveContains(query) }

            return categoryMatches && filterMatches && searchMatches
        }
    }

    var plannedRecipes: [Recipe] {
        recipes.filter { plannedIDs.contains($0.id) }
    }

    func isFavorite(_ recipe: Recipe) -> Bool {
        favoriteIDs.contains(recipe.id)
    }

    func isPlanned(_ recipe: Recipe) -> Bool {
        plannedIDs.contains(recipe.id)
    }

    func toggleFavorite(_ recipe: Recipe) {
        toggle(recipe.id, in: &favoriteIDs)
        store.saveFavorites(favoriteIDs)
    }

    func togglePlanned(_ recipe: Recipe) {
        toggle(recipe.id, in: &plannedIDs)
        store.savePlannedRecipes(plannedIDs)
    }

    func note(for recipe: Recipe) -> String {
        notes[recipe.id, default: ""]
    }

    func updateNote(_ note: String, for recipe: Recipe) {
        notes[recipe.id] = note
        store.saveNotes(notes)
    }

    private func toggle(_ id: UUID, in set: inout Set<UUID>) {
        if set.contains(id) {
            set.remove(id)
        } else {
            set.insert(id)
        }
    }
}
