//
//  NoHabitsYetView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI

struct NoHabitsYetView: View {
    var body: some View {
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
    }
}
