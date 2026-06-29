# iOSApp4 - RecipeBoard

RecipeBoard is an iPadOS SwiftUI app for exploring recipes, building a weekly cooking plan, marking favorites, and saving personal kitchen notes.

## Features

- iPad-first `NavigationSplitView` layout with sidebar filters and detail content.
- Searchable recipe library with segmented filtering by all recipes, favorites, and planned meals.
- Adaptive recipe grid using reusable SwiftUI cards.
- Recipe detail screen with ingredients, instructions, prep metadata, favorite toggles, and plan toggles.
- Local note editor saved with `UserDefaults` and `Codable`.
- Settings stored with `@AppStorage` for dietary preference and metric units.
- Commented model, persistence, and view-model code to explain the app decisions.

## SwiftUI Topics Practiced

- `NavigationSplitView`, `NavigationStack`, `LazyVGrid`, `List`, `Section`, `Form`, `sheet`, and `searchable`
- `@StateObject`, `@ObservedObject`, `@Published`, `@AppStorage`, and bindings
- `Codable` models and local persistence
- Reusable SwiftUI views and adaptive iPad layouts

## Project

Open `RecipeBoard.xcodeproj` in Xcode and run the `RecipeBoard` scheme on an iPad simulator.

## Build Check

```bash
/usr/bin/xcodebuild -project RecipeBoard.xcodeproj -scheme RecipeBoard -destination 'generic/platform=iOS Simulator' -derivedDataPath ./DerivedData build
```
