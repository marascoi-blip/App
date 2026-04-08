//
//  Expense.swift
//  SpendingTracker
//

import Foundation

struct Expense: Identifiable, Codable, Hashable {
    let id: UUID
    var title: String
    var amount: Decimal
    var date: Date
    var category: ExpenseCategory
    var note: String

    init(
        id: UUID = UUID(),
        title: String,
        amount: Decimal,
        date: Date = Date(),
        category: ExpenseCategory = .other,
        note: String = ""
    ) {
        self.id = id
        self.title = title
        self.amount = amount
        self.date = date
        self.category = category
        self.note = note
    }
}
