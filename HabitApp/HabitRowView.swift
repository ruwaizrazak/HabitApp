//
//  HabitRowView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI
import UIKit // Keep UIKit for Haptics

struct HabitRowView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    let habit: Habit // Day 48: Changed from @ObservedObject to let struct
    
    @State private var showCelebration = false
    @State private var scaleEffect: CGFloat = 0.8
    @State private var opacity: Double = 0.0
    
    var body: some View {
        ZStack {
            HStack {
                Button {
                    // Check local state or viewModel state for 'isCompleting' logic
                    // Since 'habit' here is the state *before* toggle, we can check !isCompletedToday
                    let isCompleting = !habit.isCompletedToday
                    
                    withAnimation {
                        viewModel.toggleCompletion(for: habit)
                    }
                    
                    if isCompleting {
                        triggerHaptics()
                        showCelebrationAnimation()
                    }
                } label: {
                    Image(systemName: habit.isCompletedToday ? "checkmark.circle.fill" : "circle")
                        .font(.title2)
                        .foregroundStyle(habit.isCompletedToday ? .green : .gray)
                }
                .buttonStyle(.plain)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(habit.title)
                        .font(.body)
                        .strikethrough(habit.isCompletedToday)
                    
                    if !habit.desc.isEmpty {
                        Text(habit.desc)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                
                Spacer()
                
                // Streak Count
                HStack(spacing: 4) {
                    Image(systemName: "flame.fill")
                        .foregroundStyle(.orange)
                    Text("\(habit.currentStreak)")
                        .font(.subheadline)
                        .bold()
                        .foregroundStyle(.orange)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.orange.opacity(0.1))
                .cornerRadius(8)
            }
            .padding(.vertical, 8)
            .contentShape(Rectangle())
            .background(habit.isCompletedToday ? Color.green.opacity(0.1) : Color.clear)
            .cornerRadius(10)
            
            // Celebration Overlay
            if showCelebration {
                Text("Let's go! 🔥")
                    .font(.largeTitle)
                    .fontWeight(.black)
                    .foregroundStyle(.orange)
                    .shadow(radius: 2)
                    .scaleEffect(scaleEffect)
                    .opacity(opacity)
            }
        }
    }
    
    private func triggerHaptics() {
        let generator = UIImpactFeedbackGenerator(style: .heavy)
        generator.impactOccurred()
    }
    
    private func showCelebrationAnimation() {
        showCelebration = true
        scaleEffect = 0.5
        opacity = 1.0
        
        withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
            scaleEffect = 1.2
        }
        
        withAnimation(.easeOut(duration: 0.5).delay(0.8)) {
            opacity = 0.0
            scaleEffect = 1.5
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            showCelebration = false
        }
    }
}

#Preview {
    HabitRowView(habit: Habit(title: "Preview Habit", desc: "Just a preview", category: "Test", createdDate: Date(), completedDates: []))
        .environmentObject(HabitViewModel())
}
