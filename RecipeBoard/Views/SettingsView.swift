import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("dietPreference") private var dietPreference = "Flexible"
    @AppStorage("usesMetricUnits") private var usesMetricUnits = true
    @AppStorage("showsPrepReminders") private var showsPrepReminders = true

    private let dietOptions = ["Flexible", "Vegetarian", "High Protein", "Quick Meals"]

    var body: some View {
        NavigationStack {
            Form {
                Section("Cooking Profile") {
                    Picker("Diet Preference", selection: $dietPreference) {
                        ForEach(dietOptions, id: \.self) { option in
                            Text(option).tag(option)
                        }
                    }

                    Toggle("Use Metric Units", isOn: $usesMetricUnits)
                    Toggle("Prep Reminders", isOn: $showsPrepReminders)
                }

                Section("About") {
                    LabeledContent("App", value: "RecipeBoard")
                    LabeledContent("Platform", value: "iPadOS")
                    LabeledContent("Version", value: "1.0")
                }
            }
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}
