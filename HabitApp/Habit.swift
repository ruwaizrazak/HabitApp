//
//  Habit.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import Foundation

// Day 48: Structs, Codable, and UserDefaults
// We use a struct instead of a Core Data Class because structs are simpler and value types.
// Codable allows us to easily convert this struct to JSON for saving in UserDefaults.

struct Habit: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var desc: String
    var category: String
    var createdDate: Date
    var completedDates: [Date] // We store a list of dates when the habit was completed
    
    // Check if completed today using Calendar
    var isCompletedToday: Bool {
        let calendar = Calendar.current
        return completedDates.contains { date in
            calendar.isDateInToday(date)
        }
    }
    
    // Calculate streak
    // Using a Computed Property to dynamically calculate streak from completedDates
    var currentStreak: Int {
        let calendar = Calendar.current
        let sortedDates = completedDates.sorted(by: >)
        let today = calendar.startOfDay(for: Date())
        let yesterday = calendar.date(byAdding: .day, value: -1, to: today)!
        
        guard !sortedDates.isEmpty else { return 0 }
        
        var streak = 0
        var checkDate = today
        
        // If not completed today, check if completed yesterday to maintain streak
        let completedToday = sortedDates.contains { calendar.isDate($0, inSameDayAs: today) }
        
        if completedToday {
            streak = 1
            checkDate = yesterday
        } else {
            let completedYesterday = sortedDates.contains { calendar.isDate($0, inSameDayAs: yesterday) }
            if completedYesterday {
                streak = 1
                checkDate = calendar.date(byAdding: .day, value: -1, to: yesterday)!
            } else {
                return 0
            }
        }
        
        // Count backwards
        while true {
            let targetDate = checkDate
            let hasCompletion = sortedDates.contains { calendar.isDate($0, inSameDayAs: targetDate) }
            if hasCompletion {
                streak += 1
                checkDate = calendar.date(byAdding: .day, value: -1, to: targetDate)!
            } else {
                break
            }
        }
        
        return streak
    }
}
