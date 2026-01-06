//
//  ContentView.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @StateObject private var viewModel: HabitViewModel
    
    init() {
        let context = PersistenceController.shared.container.viewContext
        _viewModel = StateObject(wrappedValue: HabitViewModel(context: context))
    }
    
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
