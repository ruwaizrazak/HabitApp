//
//  HabitViewModel.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import Foundation
import Combine
import SwiftUI

// Day 48: View Model with UserDefaults
// Responsible for Business Logic and Data Persistence

class HabitViewModel: ObservableObject {
    @Published var habits: [Habit] = [] {
        didSet {
            // Auto-save whenever habits array changes
            saveHabits()
        }
    }
    
    private let saveKey = "SavedHabits"
    
    init() {
        loadHabits()
    }
    
    // MARK: - Data Persistence (Day 48)
    
    func saveHabits() {
        // Encoding: Struct -> JSON Data
        if let encoded = try? JSONEncoder().encode(habits) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    func loadHabits() {
        // Decoding: JSON Data -> Struct
        if let data = UserDefaults.standard.data(forKey: saveKey) {
            if let decoded = try? JSONDecoder().decode([Habit].self, from: data) {
                habits = decoded
                return
            }
        }
        habits = []
    }
    
    // MARK: - CRUD Operations
    
    func addHabit(title: String, description: String, category: String? = nil) {
        let newHabit = Habit(
            title: title,
            desc: description,
            category: category ?? "General",
            createdDate: Date(),
            completedDates: []
        )
        habits.append(newHabit)
    }
    
    func deleteHabit(_ habit: Habit) {
        if let index = habits.firstIndex(where: { $0.id == habit.id }) {
            habits.remove(at: index)
        }
    }
    
    // MARK: - Completion Logic
    
    func toggleCompletion(for habit: Habit) {
        if let index = habits.firstIndex(where: { $0.id == habit.id }) {
            var updatedHabit = habits[index]
            let calendar = Calendar.current
            
            if updatedHabit.isCompletedToday {
                // Remove today's completion
                updatedHabit.completedDates.removeAll { date in
                    calendar.isDateInToday(date)
                }
            } else {
                // Add completion
                updatedHabit.completedDates.append(Date())
            }
            
            // Value type update in array triggers publisher
            habits[index] = updatedHabit
        }
    }
    
    func isCompletedToday(_ habit: Habit) -> Bool {
        return habit.isCompletedToday
    }
    
    func calculateStreak(for habit: Habit) -> Int {
        return habit.currentStreak
    }
    
    // MARK: - Dashboard Logic
    
    func getTodayProgress() -> (completed: Int, total: Int) {
        let completed = habits.filter { $0.isCompletedToday }.count
        return (completed, habits.count)
    }
}
