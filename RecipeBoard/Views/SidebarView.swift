import SwiftUI

struct SidebarView: View {
    @ObservedObject var viewModel: RecipeBoardViewModel
    @Binding var isShowingSettings: Bool

    var body: some View {
        List(selection: $viewModel.selectedCategory) {
            Section("Library") {
                Button {
                    viewModel.selectedCategory = nil
                } label: {
                    Label("All Recipes", systemImage: "books.vertical")
                }

                ForEach(Recipe.Category.allCases) { category in
                    Button {
                        viewModel.selectedCategory = category
                    } label: {
                        Label(category.rawValue, systemImage: iconName(for: category))
                    }
                }
            }

            Section("This Week") {
                if viewModel.plannedRecipes.isEmpty {
                    Text("No meals planned yet")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(viewModel.plannedRecipes) { recipe in
                        Label(recipe.name, systemImage: "calendar.badge.clock")
                    }
                }
            }
        }
        .navigationTitle("RecipeBoard")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isShowingSettings = true
                } label: {
                    Image(systemName: "slider.horizontal.3")
                }
                .accessibilityLabel("Settings")
            }
        }
    }

    private func iconName(for category: Recipe.Category) -> String {
        switch category {
        case .breakfast:
            return "sunrise"
        case .lunch:
            return "takeoutbag.and.cup.and.straw"
        case .dinner:
            return "fork.knife.circle"
        case .dessert:
            return "birthday.cake"
        }
    }
}
