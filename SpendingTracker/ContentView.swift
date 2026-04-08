//
//  ContentView.swift
//  SpendingTracker
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: ExpenseStore
    @State private var isPresentingAddSheet = false
    @State private var selectedMonth: Date = Date()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                SummaryHeaderView(
                    total: store.total(forMonth: selectedMonth),
                    month: selectedMonth,
                    byCategory: store.totalsByCategory(forMonth: selectedMonth)
                )
                .padding(.horizontal)
                .padding(.top, 8)

                ExpenseListView(
                    expenses: store.expenses(forMonth: selectedMonth),
                    onDelete: { offsets in
                        let items = store.expenses(forMonth: selectedMonth)
                        let ids = offsets.map { items[$0].id }
                        store.delete(ids: ids)
                    }
                )
            }
            .navigationTitle("Le mie spese")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    MonthPickerButton(selectedMonth: $selectedMonth)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isPresentingAddSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .accessibilityLabel("Aggiungi spesa")
                }
            }
            .sheet(isPresented: $isPresentingAddSheet) {
                AddExpenseView { newExpense in
                    store.add(newExpense)
                }
            }
        }
    }
}

private struct MonthPickerButton: View {
    @Binding var selectedMonth: Date

    private var formatter: DateFormatter {
        let f = DateFormatter()
        f.locale = Locale(identifier: "it_IT")
        f.dateFormat = "LLLL yyyy"
        return f
    }

    var body: some View {
        Menu {
            Button("Mese precedente") {
                if let prev = Calendar.current.date(byAdding: .month, value: -1, to: selectedMonth) {
                    selectedMonth = prev
                }
            }
            Button("Mese successivo") {
                if let next = Calendar.current.date(byAdding: .month, value: 1, to: selectedMonth) {
                    selectedMonth = next
                }
            }
            Button("Mese corrente") {
                selectedMonth = Date()
            }
        } label: {
            HStack(spacing: 4) {
                Image(systemName: "calendar")
                Text(formatter.string(from: selectedMonth).capitalized)
                    .font(.subheadline.weight(.medium))
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(ExpenseStore.preview)
}
