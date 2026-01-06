//
//  HabitRowView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI

struct HabitRowView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    let habit: Habit
    
    var body: some View {
        HStack {
            Button {
                viewModel.toggleCompletion(for: habit)
            } label: {
                Image(systemName: viewModel.isCompletedToday(habit) ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(viewModel.isCompletedToday(habit) ? .green : .gray)
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(habit.title ?? "Untitled")
                    .font(.body)
                
                if let desc = habit.desc, !desc.isEmpty {
                    Text(desc)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())
        .background(viewModel.isCompletedToday(habit) ? Color.green.opacity(0.1) : Color.clear)
    }
}
