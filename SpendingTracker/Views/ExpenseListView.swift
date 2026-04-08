//
//  ExpenseListView.swift
//  SpendingTracker
//

import SwiftUI

struct ExpenseListView: View {
    let expenses: [Expense]
    let onDelete: (IndexSet) -> Void

    var body: some View {
        if expenses.isEmpty {
            ContentUnavailableView {
                Label("Nessuna spesa", systemImage: "tray")
            } description: {
                Text("Tocca il pulsante + per aggiungere la tua prima spesa di questo mese.")
            }
            .frame(maxHeight: .infinity)
        } else {
            List {
                ForEach(expenses) { expense in
                    ExpenseRow(expense: expense)
                }
                .onDelete(perform: onDelete)
            }
            .listStyle(.plain)
        }
    }
}

private struct ExpenseRow: View {
    let expense: Expense

    private var currencyFormatter: NumberFormatter {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.locale = Locale(identifier: "it_IT")
        return f
    }

    private var dateFormatter: DateFormatter {
        let f = DateFormatter()
        f.locale = Locale(identifier: "it_IT")
        f.dateStyle = .medium
        return f
    }

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(expense.category.color.opacity(0.18))
                    .frame(width: 40, height: 40)
                Image(systemName: expense.category.systemImage)
                    .foregroundStyle(expense.category.color)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(expense.title)
                    .font(.body.weight(.medium))
                Text(dateFormatter.string(from: expense.date))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(currencyFormatter.string(from: expense.amount as NSDecimalNumber) ?? "—")
                .font(.body.weight(.semibold))
                .monospacedDigit()
        }
        .padding(.vertical, 4)
    }
}
