//
//  AppRoute.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 01/09/26.
//

import Foundation

enum AppRoute: Hashable, Identifiable {
    case workout
    case history
    case detail(workout: Workout)
    
    var id: String {
        switch self {
        case .workout: return "workout"
        case .history: return "history"
        case .detail(let workout): return "detail-\(workout.name)"
        }
    }
}
