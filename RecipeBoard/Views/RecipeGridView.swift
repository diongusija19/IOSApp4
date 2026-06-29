import SwiftUI

struct RecipeGridView: View {
    @ObservedObject var viewModel: RecipeBoardViewModel
    @Binding var selectedRecipeID: Recipe.ID?

    private let columns = [
        GridItem(.adaptive(minimum: 240, maximum: 340), spacing: 16)
    ]

    var body: some View {
        VStack(spacing: 0) {
            Picker("Filter", selection: $viewModel.selectedFilter) {
                ForEach(RecipeFilter.allCases) { filter in
                    Text(filter.rawValue).tag(filter)
                }
            }
            .pickerStyle(.segmented)
            .padding([.horizontal, .top])

            if viewModel.filteredRecipes.isEmpty {
                ContentUnavailableView("Nothing Found", systemImage: "magnifyingglass", description: Text("Adjust the category, filter, or search text."))
            } else {
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(viewModel.filteredRecipes) { recipe in
                            RecipeCardView(
                                recipe: recipe,
                                isFavorite: viewModel.isFavorite(recipe),
                                isPlanned: viewModel.isPlanned(recipe),
                                isSelected: selectedRecipeID == recipe.id
                            )
                            .onTapGesture {
                                selectedRecipeID = recipe.id
                            }
                        }
                    }
                    .padding()
                }
            }
        }
        .onAppear {
            selectedRecipeID = selectedRecipeID ?? viewModel.filteredRecipes.first?.id
        }
        .onChange(of: viewModel.filteredRecipes) { _, recipes in
            guard let selectedRecipeID, recipes.contains(where: { $0.id == selectedRecipeID }) else {
                self.selectedRecipeID = recipes.first?.id
                return
            }
        }
    }
}
