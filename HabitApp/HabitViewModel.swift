//
//  HabitViewModel.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import Foundation
import Combine
import SwiftUI
import CoreData

class HabitViewModel: ObservableObject {
    private let viewContext: NSManagedObjectContext
    
    @Published var habits: [Habit] = []
    
    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.viewContext = context
        fetchHabits()
    }
    
    // MARK: - Fetch Habits
    func fetchHabits() {
        let request: NSFetchRequest<Habit> = Habit.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Habit.createdDate, ascending: false)]
        
        do {
            habits = try viewContext.fetch(request)
        } catch {
            print("Error fetching habits: \(error)")
        }
    }
    
    // MARK: - Create Habit
    func addHabit(title: String, description: String, category: String? = nil) {
        let newHabit = Habit(context: viewContext)
        newHabit.id = UUID()
        newHabit.title = title
        newHabit.desc = description
        newHabit.createdDate = Date()
        newHabit.category = category
        
        saveContext()
        fetchHabits()
    }
    
    // MARK: - Delete Habit
    func deleteHabit(_ habit: Habit) {
        viewContext.delete(habit)
        saveContext()
        fetchHabits()
    }
    
    // MARK: - Toggle Completion for Today
    func toggleCompletion(for habit: Habit) {
        let today = Calendar.current.startOfDay(for: Date())
        
        // Check if already completed today
        if let existingCompletion = getCompletion(for: habit, on: today) {
            // Remove completion
            viewContext.delete(existingCompletion)
        } else {
            // Add completion
            let completion = Completion(context: viewContext)
            completion.id = UUID()
            completion.date = today
            completion.completedAt = Date()
            completion.habit = habit
        }
        
        saveContext()
    }
    
    // MARK: - Check if Habit Completed Today
    func isCompletedToday(_ habit: Habit) -> Bool {
        let today = Calendar.current.startOfDay(for: Date())
        return getCompletion(for: habit, on: today) != nil
    }
    
    // MARK: - Get Completion for Specific Date
    private func getCompletion(for habit: Habit, on date: Date) -> Completion? {
        let completions = habit.completions as? Set<Completion> ?? []
        return completions.first { completion in
            guard let completionDate = completion.date else { return false }
            return Calendar.current.isDate(completionDate, inSameDayAs: date)
        }
    }
    
    // MARK: - Get Today's Progress
    func getTodayProgress() -> (completed: Int, total: Int) {
        let completed = habits.filter { isCompletedToday($0) }.count
        return (completed, habits.count)
    }
    
    // MARK: - Calculate Streak
    func calculateStreak(for habit: Habit) -> Int {
        let completions = habit.completions as? Set<Completion> ?? []
        // Get all completion dates, sorted descending
        let dates = completions.compactMap { $0.date }.sorted(by: { $0 > $1 })
        
        guard !dates.isEmpty else { return 0 }
        
        var streak = 0
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let yesterday = calendar.date(byAdding: .day, value: -1, to: today)!
        
        // Check if completed today or yesterday to start the streak
        let mostRecent = calendar.startOfDay(for: dates[0])
        
        if mostRecent == today {
            streak = 1
        } else if mostRecent == yesterday {
            streak = 0 // Will increment in loop if we treat it right, or we can start with 0 and check consecutive
            // Actually, if most recent is yesterday, streak is at least 1 (yesterday).
            // Let's loop and count consecutive days backwards from today/yesterday.
        } else {
            return 0 // Streak broken
        }
        
        // Robust counting:
        // We look for a completion on 'currentDayToCheck'.
        // If found, increment streak, move to previous day.
        // If not found, stop.
        
        // Start checking from Today
        var currentDayToCheck = today
        
        // If not completed today, we can still have a streak if we completed yesterday (streak valid for today before completion)
        // BUT the requirements usually imply "current streak" includes today if done, or up to yesterday.
        // User asked: "streak count which would reset if the user hasnt completed the habit everyday."
        
        // Algorithm:
        // 1. Check if we have completion today.
        //    If yes, streak starts at 1. Next check yesterday.
        //    If no, check if we have completion yesterday.
        //      If yes, streak starts at 1 (representing yesterday). Next check day before yesterday.
        //      If no, streak is 0.
        
        let completedToday = dates.contains { calendar.isDate($0, inSameDayAs: today) }
        
        if completedToday {
            streak = 1
            currentDayToCheck = yesterday
        } else {
            let completedYesterday = dates.contains { calendar.isDate($0, inSameDayAs: yesterday) }
            if completedYesterday {
                streak = 1
                currentDayToCheck = calendar.date(byAdding: .day, value: -1, to: yesterday)!
            } else {
                return 0
            }
        }
        
        // Count backwards
        while true {
            let hasCompletion = dates.contains { calendar.isDate($0, inSameDayAs: currentDayToCheck) }
            if hasCompletion {
                streak += 1
                currentDayToCheck = calendar.date(byAdding: .day, value: -1, to: currentDayToCheck)!
            } else {
                break
            }
        }
        
        return streak
    }
    
    // MARK: - Save Context
    private func saveContext() {
        do {
            try viewContext.save()
        } catch {
            print("Error saving context: \(error)")
        }
    }
}
