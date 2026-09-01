//
//  AppCoordinator.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 01/09/26.
//

import SwiftUI
import TreinoPerfil

@Observable
final class AppCoordinator {
    // MARK: - Navigation States
    var path = NavigationPath()
    var activeSheet: SheetRoute?
    
    // MARK: - Navigation Actions
    func push(_ route: AppRoute) {
        path.append(route)
    }
    
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func popToRoot() {
        path = NavigationPath()
    }
    
    func presentSheet(_ sheet: SheetRoute) {
        activeSheet = sheet
    }
    
    func dismissSheet() {
        activeSheet = nil
    }
    
    // MARK: - View Builder
    @ViewBuilder
    func build(route: AppRoute) -> some View {
        switch route {
        case .detail(let workout):
            // Detail workout info
            EmptyView()
        case .workout:
            // Procees workout
            EmptyView()
        case .history:
            // History workout
            EmptyView()
        }
    }
    
    @ViewBuilder
    func build(sheet: SheetRoute) -> some View {
        switch sheet {
        case .profile:
            // Bottom sheet or modal with profile detail
            DetailView()
                .onDisappear() {
                    self.dismissSheet()
                }
        }
    }
}

