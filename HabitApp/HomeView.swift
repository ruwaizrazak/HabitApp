//
//  HomeView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI
import Combine
import CoreData

struct HomeView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @State private var currentDate = Date()
    
    // Timer to update countdown
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Date Header
                VStack(alignment: .leading, spacing: 4) {
                    Text(currentDate.formatted(.dateTime.weekday(.wide)))
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text(currentDate.formatted(.dateTime.day().month(.wide)))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                .padding(.top)
                
                // Countdown Timer
                VStack {
                    Text(timeUntilMidnight())
                        .font(.system(size: 56, weight: .light))
                        .monospacedDigit()
                    
                    Text("\(hoursUntilMidnight()) hours and \(minutesUntilMidnight()) Min left")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 32)
                
                // Today's Progress
                VStack(alignment: .leading, spacing: 8) {
                    Text("Today")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    let progress = viewModel.getTodayProgress()
                    Text("\(progress.completed)/\(progress.total) Habits done so far")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                .padding(.bottom, 8)
                
                // Habits List
                if viewModel.habits.isEmpty {
                    Spacer()
                    VStack(spacing: 12) {
                        Image(systemName: "checkmark.circle")
                            .font(.system(size: 60))
                            .foregroundStyle(.gray.opacity(0.3))
                        Text("No habits yet")
                            .font(.title3)
                            .foregroundStyle(.secondary)
                        Text("Go to Activities tab to add your first habit")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    Spacer()
                } else {
                    List {
                        ForEach(viewModel.habits, id: \.id) { habit in
                            HabitRowView(habit: habit)
                                .environmentObject(viewModel)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationBarHidden(true)
            .onReceive(timer) { _ in
                currentDate = Date()
            }
        }
    }
    
    // MARK: - Time Calculations
    private func timeUntilMidnight() -> String {
        let calendar = Calendar.current
        let now = Date()
        let midnight = calendar.startOfDay(for: calendar.date(byAdding: .day, value: 1, to: now)!)
        let components = calendar.dateComponents([.hour, .minute], from: now, to: midnight)
        
        return String(format: "%02d:%02d", components.hour ?? 0, components.minute ?? 0)
    }
    
    private func hoursUntilMidnight() -> Int {
        let calendar = Calendar.current
        let now = Date()
        let midnight = calendar.startOfDay(for: calendar.date(byAdding: .day, value: 1, to: now)!)
        let components = calendar.dateComponents([.hour], from: now, to: midnight)
        return components.hour ?? 0
    }
    
    private func minutesUntilMidnight() -> Int {
        let calendar = Calendar.current
        let now = Date()
        let midnight = calendar.startOfDay(for: calendar.date(byAdding: .day, value: 1, to: now)!)
        let components = calendar.dateComponents([.hour, .minute], from: now, to: midnight)
        return components.minute ?? 0
    }
}

// MARK: - Habit Row View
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

#Preview {
    HomeView()
        .environmentObject(HabitViewModel())
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
