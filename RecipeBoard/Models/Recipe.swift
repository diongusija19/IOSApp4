import Foundation

/// A small value model keeps recipe data easy to render, filter, and persist.
struct Recipe: Identifiable, Codable, Hashable {
    enum Category: String, CaseIterable, Codable, Identifiable {
        case breakfast = "Breakfast"
        case lunch = "Lunch"
        case dinner = "Dinner"
        case dessert = "Dessert"

        var id: String { rawValue }
    }

    let id: UUID
    let name: String
    let category: Category
    let summary: String
    let prepMinutes: Int
    let cookMinutes: Int
    let servings: Int
    let accentColorName: String
    let ingredients: [String]
    let steps: [String]

    var totalMinutes: Int {
        prepMinutes + cookMinutes
    }
}
