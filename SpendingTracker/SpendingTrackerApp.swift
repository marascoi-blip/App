//
//  SpendingTrackerApp.swift
//  SpendingTracker
//
//  Entry point for the monthly expense tracker iPhone app.
//

import SwiftUI

@main
struct SpendingTrackerApp: App {
    @StateObject private var store = ExpenseStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
