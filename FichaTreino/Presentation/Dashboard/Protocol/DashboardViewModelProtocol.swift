//
//  DashboardViewModelProtocol.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 01/09/26.
//

import Foundation

protocol DashboardViewModelProtocol: ObservableObject {
    
    var coordinator: AppCoordinator? { get set }
    
    var selectedTab: Int { get set }
    var workouts: [Workout] { get }
    
    func openProfile()
}
