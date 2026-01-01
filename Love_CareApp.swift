//
//  Love_CareApp.swift
//  Love&Care
//
//  Created by Ahmed Emad on 15/12/2025.
//

import SwiftUI

@main
struct Love_CareApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
