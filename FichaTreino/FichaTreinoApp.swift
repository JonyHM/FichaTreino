//
//  FichaTreinoApp.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 07/08/26.
//

import SwiftUI
import CoreData

@main
struct FichaTreinoApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
