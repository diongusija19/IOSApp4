import SwiftUI

extension Recipe {
    var accentColor: Color {
        switch accentColorName {
        case "blue":
            return .blue
        case "brown":
            return .brown
        case "green":
            return .green
        case "indigo":
            return .indigo
        case "orange":
            return .orange
        case "pink":
            return .pink
        case "teal":
            return .teal
        default:
            return .accentColor
        }
    }
}
