//
//  DashboardViewModel.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 01/09/26.
//

import SwiftUI
import Combine

class DashboardViewModel: DashboardViewModelProtocol {
    
    weak var coordinator: AppCoordinator?
    
    init(coordinator: AppCoordinator? = nil) {
        self.coordinator = coordinator
    }
    
    var selectedTab = 0
    
    @Published
    var workouts = [
        Workout(
            id: 1,
            name: "Upper Body",
            date: "Editado em 02/05/2024"
        ),
        Workout(
            id: 2,
            name: "Perna",
            date: "Editado em 28/04/2024"
        ),
        Workout(
            id: 3,
            name: "Full Body",
            date: "Editado em 20/04/2024"
        )
    ]
    
    func openProfile() {
        coordinator?.presentSheet(.profile)
    }
}

