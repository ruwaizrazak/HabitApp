//
//  HabitDetailView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI
import CoreData

struct HabitDetailView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    let habit: Habit
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Title
                Text(habit.title ?? "Untitled")
                    .font(.title)
                    .fontWeight(.bold)
                
                // Description
                if let desc = habit.desc, !desc.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Description")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        
                        Text(desc)
                            .font(.body)
                    }
                }
                
                // Category
                if let category = habit.category, !category.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Category")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        
                        Text(category)
                            .font(.body)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(8)
                    }
                }
                
                // Created Date
                if let createdDate = habit.createdDate {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Created")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        
                        Text(createdDate.formatted(date: .long, time: .omitted))
                            .font(.body)
                    }
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationView {
        HabitDetailView(habit: Habit())
            .environmentObject(HabitViewModel())
    }
}
