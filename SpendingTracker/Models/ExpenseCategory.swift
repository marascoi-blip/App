//
//  ExpenseCategory.swift
//  SpendingTracker
//

import SwiftUI

enum ExpenseCategory: String, CaseIterable, Codable, Identifiable {
    case food = "Cibo"
    case transport = "Trasporti"
    case housing = "Casa"
    case entertainment = "Svago"
    case health = "Salute"
    case shopping = "Shopping"
    case bills = "Bollette"
    case other = "Altro"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .food:          return "fork.knife"
        case .transport:     return "car.fill"
        case .housing:       return "house.fill"
        case .entertainment: return "film.fill"
        case .health:        return "heart.fill"
        case .shopping:      return "bag.fill"
        case .bills:         return "bolt.fill"
        case .other:         return "ellipsis.circle.fill"
        }
    }

    var color: Color {
        switch self {
        case .food:          return .orange
        case .transport:     return .blue
        case .housing:       return .brown
        case .entertainment: return .pink
        case .health:        return .red
        case .shopping:      return .purple
        case .bills:         return .yellow
        case .other:         return .gray
        }
    }
}
