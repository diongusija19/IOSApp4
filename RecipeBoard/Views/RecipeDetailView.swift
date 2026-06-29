import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe
    @ObservedObject var viewModel: RecipeBoardViewModel
    @State private var draftNote = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                header
                metrics
                ingredients
                steps
                notes
            }
            .padding(28)
            .frame(maxWidth: 760, alignment: .leading)
        }
        .navigationTitle(recipe.name)
        .onAppear {
            draftNote = viewModel.note(for: recipe)
        }
        .onChange(of: recipe.id) {
            draftNote = viewModel.note(for: recipe)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(recipe.category.rawValue.uppercased())
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(recipe.accentColor)

                    Text(recipe.name)
                        .font(.largeTitle.bold())

                    Text(recipe.summary)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                HStack {
                    Button {
                        viewModel.toggleFavorite(recipe)
                    } label: {
                        Image(systemName: viewModel.isFavorite(recipe) ? "heart.fill" : "heart")
                    }
                    .buttonStyle(.bordered)
                    .tint(.red)
                    .accessibilityLabel(viewModel.isFavorite(recipe) ? "Remove favorite" : "Add favorite")

                    Button {
                        viewModel.togglePlanned(recipe)
                    } label: {
                        Image(systemName: viewModel.isPlanned(recipe) ? "calendar.badge.minus" : "calendar.badge.plus")
                    }
                    .buttonStyle(.borderedProminent)
                    .accessibilityLabel(viewModel.isPlanned(recipe) ? "Remove from plan" : "Add to plan")
                }
            }
        }
    }

    private var metrics: some View {
        HStack(spacing: 12) {
            MetricTile(title: "Prep", value: "\(recipe.prepMinutes)m", systemImage: "timer")
            MetricTile(title: "Cook", value: "\(recipe.cookMinutes)m", systemImage: "flame")
            MetricTile(title: "Serves", value: "\(recipe.servings)", systemImage: "person.2")
        }
    }

    private var ingredients: some View {
        RecipeSection(title: "Ingredients", systemImage: "checklist") {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 220), spacing: 10)], alignment: .leading, spacing: 10) {
                ForEach(recipe.ingredients, id: \.self) { ingredient in
                    Label(ingredient, systemImage: "circle")
                        .font(.body)
                }
            }
        }
    }

    private var steps: some View {
        RecipeSection(title: "Method", systemImage: "list.number") {
            VStack(alignment: .leading, spacing: 14) {
                ForEach(Array(recipe.steps.enumerated()), id: \.offset) { index, step in
                    HStack(alignment: .top, spacing: 12) {
                        Text("\(index + 1)")
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                            .frame(width: 26, height: 26)
                            .background(recipe.accentColor, in: Circle())

                        Text(step)
                    }
                }
            }
        }
    }

    private var notes: some View {
        RecipeSection(title: "Kitchen Notes", systemImage: "note.text") {
            TextEditor(text: $draftNote)
                .frame(minHeight: 120)
                .padding(8)
                .background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
                .onChange(of: draftNote) { _, note in
                    viewModel.updateNote(note, for: recipe)
                }
        }
    }
}
