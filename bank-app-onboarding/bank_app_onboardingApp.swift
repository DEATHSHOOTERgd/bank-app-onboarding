//
//  bank_app_onboardingApp.swift
//  bank-app-onboarding
//
//  Created by Giampaolo Delgado Olea on 29/3/26.
//

import SwiftUI
import SwiftData

@main
struct bank_app_onboardingApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
