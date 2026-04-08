//
//  SummaryHeaderView.swift
//  SpendingTracker
//

import SwiftUI

struct SummaryHeaderView: View {
    let total: Decimal
    let month: Date
    let byCategory: [(category: ExpenseCategory, total: Decimal)]

    private var currencyFormatter: NumberFormatter {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.locale = Locale(identifier: "it_IT")
        return f
    }

    private var monthName: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "it_IT")
        f.dateFormat = "LLLL"
        return f.string(from: month).capitalized
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Totale \(monthName)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text(currencyFormatter.string(from: total as NSDecimalNumber) ?? "—")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .contentTransition(.numericText())
            }

            if !byCategory.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(byCategory, id: \.category) { item in
                            CategoryChip(
                                category: item.category,
                                amount: item.total,
                                formatter: currencyFormatter
                            )
                        }
                    }
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(.secondarySystemBackground))
        )
    }
}

private struct CategoryChip: View {
    let category: ExpenseCategory
    let amount: Decimal
    let formatter: NumberFormatter

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: category.systemImage)
                .foregroundStyle(category.color)
            VStack(alignment: .leading, spacing: 0) {
                Text(category.rawValue)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                Text(formatter.string(from: amount as NSDecimalNumber) ?? "—")
                    .font(.caption.weight(.semibold))
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(
            Capsule().fill(Color(.systemBackground))
        )
    }
}
