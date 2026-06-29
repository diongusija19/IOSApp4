import SwiftUI

struct RecipeCardView: View {
    let recipe: Recipe
    let isFavorite: Bool
    let isPlanned: Bool
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top) {
                Image(systemName: "fork.knife")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                    .background(recipe.accentColor.gradient, in: RoundedRectangle(cornerRadius: 8))

                Spacer()

                HStack(spacing: 8) {
                    if isPlanned {
                        Image(systemName: "calendar.badge.checkmark")
                            .foregroundStyle(.blue)
                    }

                    if isFavorite {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(.red)
                    }
                }
                .font(.title3)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(recipe.name)
                    .font(.headline)
                    .lineLimit(2)

                Text(recipe.summary)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(3)
            }

            HStack {
                Label("\(recipe.totalMinutes) min", systemImage: "clock")
                Spacer()
                Label("\(recipe.servings)", systemImage: "person.2")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding()
        .frame(minHeight: 210, alignment: .top)
        .background(.background, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(isSelected ? recipe.accentColor : Color.secondary.opacity(0.18), lineWidth: isSelected ? 3 : 1)
        }
    }
}
