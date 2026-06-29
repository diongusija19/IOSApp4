import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = RecipeBoardViewModel()
    @State private var selectedRecipeID: Recipe.ID?
    @State private var isShowingSettings = false

    var selectedRecipe: Recipe? {
        viewModel.recipes.first { $0.id == selectedRecipeID } ?? viewModel.filteredRecipes.first
    }

    var body: some View {
        NavigationSplitView {
            SidebarView(viewModel: viewModel, isShowingSettings: $isShowingSettings)
        } content: {
            RecipeGridView(viewModel: viewModel, selectedRecipeID: $selectedRecipeID)
                .navigationTitle(viewModel.selectedCategory?.rawValue ?? "RecipeBoard")
                .searchable(text: $viewModel.searchText, prompt: "Search recipes or ingredients")
        } detail: {
            if let selectedRecipe {
                RecipeDetailView(recipe: selectedRecipe, viewModel: viewModel)
            } else {
                ContentUnavailableView("No Recipes", systemImage: "fork.knife", description: Text("Try clearing a filter or search term."))
            }
        }
        .sheet(isPresented: $isShowingSettings) {
            SettingsView()
        }
    }
}
