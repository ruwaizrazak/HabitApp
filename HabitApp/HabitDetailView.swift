//
//  HabitDetailView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI

struct HabitDetailView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    let habit: Habit // Struct usage
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Title
                Text(habit.title)
                    .font(.title)
                    .fontWeight(.bold)
                
                // Description
                if !habit.desc.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Description")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        
                        Text(habit.desc)
                            .font(.body)
                    }
                }
                
                // Category
                if !habit.category.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Category")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        
                        Text(habit.category)
                            .font(.body)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(8)
                    }
                }
                
                // Created Date
                VStack(alignment: .leading, spacing: 8) {
                    Text("Created")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    
                    Text(habit.createdDate.formatted(date: .long, time: .omitted))
                        .font(.body)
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
        HabitDetailView(habit: Habit(title: "Preview", desc: "Detail Preview", category: "Test", createdDate: Date(), completedDates: []))
            .environmentObject(HabitViewModel())
    }
}
