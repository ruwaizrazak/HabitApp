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
    
    // MARK: - Save Context
    private func saveContext() {
        do {
            try viewContext.save()
        } catch {
            print("Error saving context: \(error)")
        }
    }
}
