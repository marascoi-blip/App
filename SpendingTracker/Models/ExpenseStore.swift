//
//  ExpenseStore.swift
//  SpendingTracker
//
//  Observable store that persists expenses to a JSON file in the
//  user's documents directory.
//

import Foundation
import Combine

@MainActor
final class ExpenseStore: ObservableObject {
    @Published private(set) var expenses: [Expense] = []

    private let fileURL: URL

    init(filename: String = "expenses.json") {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        self.fileURL = docs.appendingPathComponent(filename)
        load()
    }

    // MARK: - CRUD

    func add(_ expense: Expense) {
        expenses.append(expense)
        expenses.sort { $0.date > $1.date }
        save()
    }

    func delete(ids: [UUID]) {
        expenses.removeAll { ids.contains($0.id) }
        save()
    }

    // MARK: - Queries

    func expenses(forMonth date: Date) -> [Expense] {
        let calendar = Calendar.current
        return expenses
            .filter { calendar.isDate($0.date, equalTo: date, toGranularity: .month) }
            .sorted { $0.date > $1.date }
    }

    func total(forMonth date: Date) -> Decimal {
        expenses(forMonth: date).reduce(Decimal(0)) { $0 + $1.amount }
    }

    func totalsByCategory(forMonth date: Date) -> [(category: ExpenseCategory, total: Decimal)] {
        let monthExpenses = expenses(forMonth: date)
        let grouped = Dictionary(grouping: monthExpenses, by: { $0.category })
        return grouped
            .map { ($0.key, $0.value.reduce(Decimal(0)) { $0 + $1.amount }) }
            .sorted { $0.1 > $1.1 }
    }

    // MARK: - Persistence

    private func load() {
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return }
        do {
            let data = try Data(contentsOf: fileURL)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            expenses = try decoder.decode([Expense].self, from: data)
        } catch {
            print("Failed to load expenses: \(error)")
        }
    }

    private func save() {
        do {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            let data = try encoder.encode(expenses)
            try data.write(to: fileURL, options: [.atomic])
        } catch {
            print("Failed to save expenses: \(error)")
        }
    }
}

extension ExpenseStore {
    /// In-memory store pre-populated with sample data for SwiftUI previews.
    static var preview: ExpenseStore {
        let store = ExpenseStore(filename: "preview-expenses.json")
        if store.expenses.isEmpty {
            store.add(Expense(title: "Spesa al supermercato", amount: 42.30, category: .food))
            store.add(Expense(title: "Abbonamento metro", amount: 35.00, category: .transport))
            store.add(Expense(title: "Cinema", amount: 12.50, category: .entertainment))
            store.add(Expense(title: "Bolletta luce", amount: 68.00, category: .bills))
        }
        return store
    }
}
