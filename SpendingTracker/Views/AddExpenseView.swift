//
//  AddExpenseView.swift
//  SpendingTracker
//

import SwiftUI

struct AddExpenseView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var title: String = ""
    @State private var amountString: String = ""
    @State private var date: Date = Date()
    @State private var category: ExpenseCategory = .food
    @State private var note: String = ""

    let onSave: (Expense) -> Void

    private var parsedAmount: Decimal? {
        let normalized = amountString.replacingOccurrences(of: ",", with: ".")
        return Decimal(string: normalized)
    }

    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty
            && (parsedAmount ?? 0) > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Dettagli") {
                    TextField("Descrizione", text: $title)
                    HStack {
                        TextField("Importo", text: $amountString)
                            .keyboardType(.decimalPad)
                        Text("€")
                            .foregroundStyle(.secondary)
                    }
                    DatePicker("Data", selection: $date, displayedComponents: .date)
                }

                Section("Categoria") {
                    Picker("Categoria", selection: $category) {
                        ForEach(ExpenseCategory.allCases) { cat in
                            Label(cat.rawValue, systemImage: cat.systemImage)
                                .tag(cat)
                        }
                    }
                    .pickerStyle(.navigationLink)
                }

                Section("Note (opzionale)") {
                    TextField("Aggiungi una nota", text: $note, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Nuova spesa")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annulla") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Salva") {
                        guard let amount = parsedAmount else { return }
                        let expense = Expense(
                            title: title.trimmingCharacters(in: .whitespaces),
                            amount: amount,
                            date: date,
                            category: category,
                            note: note.trimmingCharacters(in: .whitespaces)
                        )
                        onSave(expense)
                        dismiss()
                    }
                    .disabled(!canSave)
                }
            }
        }
    }
}

#Preview {
    AddExpenseView { _ in }
}
