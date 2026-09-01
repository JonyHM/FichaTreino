//
//  ColorTheme.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 30/08/26.
//

import SwiftUI

enum ColorTheme {
    case primary
    case secondary
    case accent
    
    var color: Color {
        switch self {
        case .primary:
            return Color(hex: "#027bb7")
        case .secondary:
            return Color(hex: "#c8daea")
        case .accent:
            return Color(hex: "#c11310")
        }
    }
}
