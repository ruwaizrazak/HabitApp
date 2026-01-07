//
//  ContentView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI

struct ContentView: View {
    // Day 48: StateObject manages the lifecycle of the ViewModel
    @StateObject private var viewModel = HabitViewModel()
    
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .environmentObject(viewModel)
            
            ActivitiesView()
                .tabItem {
                    Label("Activities", systemImage: "list.bullet")
                }
                .environmentObject(viewModel)
        }
    }
}

#Preview {
    ContentView()
}
