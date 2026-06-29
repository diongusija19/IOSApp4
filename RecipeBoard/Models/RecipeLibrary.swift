import Foundation

/// Seed data lets the app run immediately without a network dependency.
enum RecipeLibrary {
    static let recipes: [Recipe] = [
        Recipe(
            id: UUID(uuidString: "54AE8EBE-781C-4D8F-9E3D-61DD74053301")!,
            name: "Lemon Herb Salmon",
            category: .dinner,
            summary: "A bright sheet-pan dinner with crisp vegetables and flaky salmon.",
            prepMinutes: 12,
            cookMinutes: 18,
            servings: 2,
            accentColorName: "teal",
            ingredients: ["2 salmon fillets", "1 lemon", "1 zucchini", "1 cup cherry tomatoes", "2 tbsp olive oil", "Fresh dill"],
            steps: ["Heat oven to 400 F.", "Toss vegetables with oil, salt, and pepper.", "Place salmon on the pan and top with lemon slices.", "Roast until the salmon flakes easily."]
        ),
        Recipe(
            id: UUID(uuidString: "5D888B80-0AF1-4412-90E6-AE69D0C14D52")!,
            name: "Berry Oat Skillet",
            category: .breakfast,
            summary: "Warm baked oats with berries, cinnamon, and a crisp walnut top.",
            prepMinutes: 10,
            cookMinutes: 25,
            servings: 4,
            accentColorName: "indigo",
            ingredients: ["2 cups rolled oats", "1 cup mixed berries", "1 egg", "1 1/2 cups milk", "2 tbsp maple syrup", "1/3 cup walnuts"],
            steps: ["Whisk milk, egg, maple syrup, and cinnamon.", "Fold in oats and berries.", "Pour into a skillet and top with walnuts.", "Bake until set and lightly browned."]
        ),
        Recipe(
            id: UUID(uuidString: "CF99A6EA-A26E-40DE-AB52-1913086024C0")!,
            name: "Garden Pesto Pasta",
            category: .lunch,
            summary: "A fast pasta bowl with basil pesto, peas, spinach, and parmesan.",
            prepMinutes: 8,
            cookMinutes: 14,
            servings: 3,
            accentColorName: "green",
            ingredients: ["250 g pasta", "1/2 cup basil pesto", "1 cup peas", "2 cups spinach", "1/3 cup parmesan", "Toasted pine nuts"],
            steps: ["Boil pasta until al dente.", "Add peas for the final minute of cooking.", "Toss pasta with pesto and spinach.", "Finish with parmesan and pine nuts."]
        ),
        Recipe(
            id: UUID(uuidString: "31611D09-CC23-4FBD-B2D5-D95C7D34433F")!,
            name: "Miso Mushroom Rice Bowl",
            category: .dinner,
            summary: "Savory mushrooms over rice with cucumber, scallions, and sesame.",
            prepMinutes: 15,
            cookMinutes: 16,
            servings: 2,
            accentColorName: "brown",
            ingredients: ["2 cups cooked rice", "250 g mushrooms", "1 tbsp miso", "1 tbsp soy sauce", "1 cucumber", "Sesame seeds"],
            steps: ["Cook mushrooms until deeply browned.", "Stir miso with soy sauce and a splash of water.", "Glaze mushrooms with the miso mixture.", "Serve over rice with cucumber and sesame."]
        ),
        Recipe(
            id: UUID(uuidString: "AEB572C8-93A7-4F50-8A05-E310333532BB")!,
            name: "Citrus Avocado Toasts",
            category: .breakfast,
            summary: "Crunchy sourdough topped with avocado, orange, chili, and herbs.",
            prepMinutes: 10,
            cookMinutes: 4,
            servings: 2,
            accentColorName: "orange",
            ingredients: ["2 sourdough slices", "1 avocado", "1 orange", "Chili flakes", "Cilantro", "Lime juice"],
            steps: ["Toast sourdough until crisp.", "Mash avocado with lime and salt.", "Top toast with avocado and orange segments.", "Finish with chili flakes and cilantro."]
        ),
        Recipe(
            id: UUID(uuidString: "973F04C0-B0D6-44CC-B913-3CE3A546674D")!,
            name: "Cocoa Chia Pudding",
            category: .dessert,
            summary: "A make-ahead chocolate pudding with chia seeds and berries.",
            prepMinutes: 7,
            cookMinutes: 0,
            servings: 3,
            accentColorName: "pink",
            ingredients: ["1/3 cup chia seeds", "1 1/4 cups milk", "2 tbsp cocoa", "2 tbsp honey", "Vanilla", "Fresh berries"],
            steps: ["Whisk milk, cocoa, honey, and vanilla.", "Stir in chia seeds.", "Chill until thick, stirring once.", "Serve with berries."]
        )
    ]
}
