//
//  HabitAppApp.swift
//  HabitApp
//
//  Created by ruwaiz razak on 06/01/26.
//

import SwiftUI
@main
struct HabitAppApp: App {
    // Day 48: We removed persistenceController as we are using UserDefaults now.
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                // We don't need to inject managedObjectContext anymore
        }
    }
}
