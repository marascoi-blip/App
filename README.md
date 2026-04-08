# SpendingTracker

App iPhone in SwiftUI per tenere traccia delle spese mensili.

## Funzionalità

- Aggiunta rapida di nuove spese con descrizione, importo, data, categoria e note
- 8 categorie predefinite (Cibo, Trasporti, Casa, Svago, Salute, Shopping, Bollette, Altro) con icone e colori dedicati
- Totale mensile in evidenza e riepilogo per categoria in scorrimento orizzontale
- Navigazione tra i mesi (precedente, corrente, successivo)
- Swipe-to-delete per rimuovere le spese
- Persistenza locale su file JSON nella Documents directory
- Localizzazione in italiano con formato valuta EUR

## Requisiti

- Xcode 15.2 o superiore
- iOS 17.0 o superiore
- Swift 5.9+

## Come eseguire

1. Apri `SpendingTracker.xcodeproj` in Xcode
2. Seleziona un simulatore iPhone (es. iPhone 15)
3. Premi `Cmd + R` per buildare ed eseguire

## Struttura del progetto

```
SpendingTracker/
├── SpendingTrackerApp.swift      # Entry point @main
├── ContentView.swift             # Schermata principale con NavigationStack
├── Models/
│   ├── Expense.swift             # Modello dato spesa
│   ├── ExpenseCategory.swift     # Enum categorie con icone e colori
│   └── ExpenseStore.swift        # ObservableObject + persistenza JSON
├── Views/
│   ├── SummaryHeaderView.swift   # Header con totale del mese
│   ├── ExpenseListView.swift     # Lista spese con swipe-to-delete
│   └── AddExpenseView.swift      # Form per aggiungere nuova spesa
├── Assets.xcassets/              # AppIcon + AccentColor
└── Preview Content/              # Asset per le SwiftUI Previews
```

## Architettura

L'app segue un pattern semplice MVVM dove `ExpenseStore` è un `ObservableObject`
iniettato nell'environment SwiftUI e fornisce sia le operazioni CRUD che le
query aggregate (totale per mese, totali per categoria).

La persistenza avviene su file JSON scritto atomicamente nella directory
Documents dell'app, caricato all'avvio. Il formato usa `ISO8601` per le date e
`Decimal` per gli importi per evitare errori di arrotondamento.
