//
//  AddHabitView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI

struct AddHabitView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var title = ""
    @State private var description = ""
    @State private var category = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField("Habit Name", text: $title)
                    TextField("Description (optional)", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section {
                    TextField("Category (optional)", text: $category)
                } header: {
                    Text("Category")
                } footer: {
                    Text("e.g., Health, Learning, Creative")
                }
            }
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add") {
                        addHabit()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
    
    private func addHabit() {
        let trimmedTitle = title.trimmingCharacters(in: .whitespaces)
        let trimmedCategory = category.trimmingCharacters(in: .whitespaces)
        
        viewModel.addHabit(
            title: trimmedTitle,
            description: description,
            category: trimmedCategory.isEmpty ? nil : trimmedCategory
        )
        
        dismiss()
    }
}

#Preview {
    AddHabitView()
        .environmentObject(HabitViewModel())
}
