//
//  HabitTrackerApp.swift
//  HabitTracker
//
//  Created by Hilal Tezcan on 7.12.2026.
//

import SwiftUI

@main
struct HabitTrackerApp: App {
    @State private var habitVM = HabitViewModel()
    var body: some Scene {
        WindowGroup {
            HabitListView()
                .environment(habitVM)
        }
    }
}
