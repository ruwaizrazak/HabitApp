//
//  HabitRowView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI
import CoreData
import UIKit

struct HabitRowView: View {
    @EnvironmentObject var viewModel: HabitViewModel
    @ObservedObject var habit: Habit  // ← Changed from 'let' to '@ObservedObject'
    
    @State private var showCelebration = false
    @State private var scaleEffect: CGFloat = 0.8
    @State private var opacity: Double = 0.0
    
    var body: some View {
        ZStack {
            HStack {
                Button {
                    let isCompleting = !viewModel.isCompletedToday(habit)
                    
                    withAnimation {
                        viewModel.toggleCompletion(for: habit)
                    }
                    
                    if isCompleting {
                        triggerHaptics()
                        showCelebrationAnimation()
                    }
                } label: {
                    Image(systemName: viewModel.isCompletedToday(habit) ? "checkmark.circle.fill" : "circle")
                        .font(.title2)
                        .foregroundStyle(viewModel.isCompletedToday(habit) ? .green : .gray)
                }
                .buttonStyle(.plain)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(habit.title ?? "Untitled")
                        .font(.body)
                        .strikethrough(viewModel.isCompletedToday(habit))
                    
                    if let desc = habit.desc, !desc.isEmpty {
                        Text(desc)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                
                Spacer()
                
                // Streak Count
                HStack(spacing: 4) {
                    Image(systemName: "flame.fill")
                        .foregroundStyle(.orange)
                    Text("\(viewModel.calculateStreak(for: habit))")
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
            .background(viewModel.isCompletedToday(habit) ? Color.green.opacity(0.1) : Color.clear)
            .cornerRadius(10) // Rounded background for the row
            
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
    HabitRowView(habit: Habit())
        .environmentObject(HabitViewModel())
}
