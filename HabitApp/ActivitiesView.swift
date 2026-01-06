//
//  ActivitiesView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI
import CoreData

struct ActivitiesView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.habits.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "star.circle")
                            .font(.system(size: 80))
                            .foregroundStyle(.gray.opacity(0.3))
                        
                        Text("No habits yet")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Tap + to create your first habit")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                } else {
                    List {
                        ForEach(viewModel.habits, id: \.id) { habit in
                            NavigationLink {
                                HabitDetailView(habit: habit)
                                    .environmentObject(viewModel)
                            } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(habit.title ?? "Untitled")
                                        .font(.headline)
                                    
                                    if let desc = habit.desc, !desc.isEmpty {
                                        Text(desc)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                            .lineLimit(2)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                        }
                        .onDelete(perform: deleteHabits)
                    }
                }
            }
            .navigationTitle("Activities")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddHabitView()
                    .environmentObject(viewModel)
            }
        }
    }
    
    private func deleteHabits(at offsets: IndexSet) {
        for index in offsets {
            let habit = viewModel.habits[index]
            viewModel.deleteHabit(habit)
        }
    }
}

#Preview {
    ActivitiesView()
        .environmentObject(HabitViewModel())
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
