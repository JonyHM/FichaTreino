//
//  AppView.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 01/09/26.
//

import SwiftUI

struct AppView: View {
    @State private var coordinator = AppCoordinator()
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            let viewModel = DashboardViewModel()
            DashboardView(viewModel: viewModel)
                .environment(coordinator) // Inject to child views
                .navigationDestination(for: AppRoute.self) { route in
                    coordinator.build(route: route)
                }
                .sheet(item: $coordinator.activeSheet) { sheet in
                    coordinator.build(sheet: sheet)
                }
        }
    }
}
