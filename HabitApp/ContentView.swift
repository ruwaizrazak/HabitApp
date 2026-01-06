//
//  ContentView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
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
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
