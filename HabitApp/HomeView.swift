//
//  HomeView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI
import Combine

struct HomeView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @State private var currentDate = Date()
    
    // Timer to update countdown
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Date Header
                VStack(alignment: .leading, spacing: 0) {
                    Text(currentDate.formatted(.dateTime.weekday(.wide)))
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text(currentDate.formatted(.dateTime.day().month(.wide)))
                        .font(.title3)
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
                VStack(alignment: .leading, spacing: 0) {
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
                    NoHabitsYetView()
                    Spacer()
                } else {
                    List {
                        ForEach(viewModel.habits) { habit in
                            HabitRowView(habit: habit)
                            // We don't strictly need .environmentObject(viewModel) here if it's already in the parent context
                            // but keeping it doesn't hurt.
                        }
                        .onDelete { indexSet in
                            for index in indexSet {
                                viewModel.deleteHabit(viewModel.habits[index])
                            }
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



#Preview {
    HomeView()
        .environmentObject(HabitViewModel())
}
