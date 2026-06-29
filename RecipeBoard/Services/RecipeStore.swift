import Foundation

/// Stores lightweight user choices separately from the static recipe catalog.
final class RecipeStore {
    private let defaults: UserDefaults
    private let favoritesKey = "favoriteRecipeIDs"
    private let plannedKey = "plannedRecipeIDs"
    private let notesKey = "recipeNotes"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func loadFavorites() -> Set<UUID> {
        loadIDSet(forKey: favoritesKey)
    }

    func saveFavorites(_ ids: Set<UUID>) {
        saveIDSet(ids, forKey: favoritesKey)
    }

    func loadPlannedRecipes() -> Set<UUID> {
        loadIDSet(forKey: plannedKey)
    }

    func savePlannedRecipes(_ ids: Set<UUID>) {
        saveIDSet(ids, forKey: plannedKey)
    }

    func loadNotes() -> [UUID: String] {
        guard let data = defaults.data(forKey: notesKey),
              let rawNotes = try? JSONDecoder().decode([String: String].self, from: data) else {
            return [:]
        }

        return rawNotes.reduce(into: [:]) { result, pair in
            if let id = UUID(uuidString: pair.key) {
                result[id] = pair.value
            }
        }
    }

    func saveNotes(_ notes: [UUID: String]) {
        let rawNotes = Dictionary(uniqueKeysWithValues: notes.map { ($0.key.uuidString, $0.value) })
        if let data = try? JSONEncoder().encode(rawNotes) {
            defaults.set(data, forKey: notesKey)
        }
    }

    private func loadIDSet(forKey key: String) -> Set<UUID> {
        guard let data = defaults.data(forKey: key),
              let strings = try? JSONDecoder().decode([String].self, from: data) else {
            return []
        }

        return Set(strings.compactMap(UUID.init(uuidString:)))
    }

    private func saveIDSet(_ ids: Set<UUID>, forKey key: String) {
        let strings = ids.map(\.uuidString).sorted()
        if let data = try? JSONEncoder().encode(strings) {
            defaults.set(data, forKey: key)
        }
    }
}
