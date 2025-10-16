import SwiftUI

/// 🔹 Aufgabe: Sheet-Ansicht zum Hinzufügen eines neuen Getränks
/// Beschreibung: Öffnet sich aus der Wasser-Tracking-Ansicht (WaterTrackerView),
/// um neue Getränke dem aktuellen Tag hinzuzufügen oder einen neuen Tag zu erstellen.
struct AddDrinkView: View {
    /// 🔹 Aufgabe: Binding zur Hauptliste der Tage
    /// Wird genutzt, um neue Getränke zum jeweiligen Tag hinzuzufügen.
    @Binding var days: [Day]
    
    /// 🔹 Aufgabe: Zugriff auf die Environment-Funktion zum Schließen der View
    /// Ermöglicht das automatische Schließen des Sheets nach dem Speichern.
    @Environment(\.dismiss) var dismiss
    
    /// 🔹 Aufgabe: State für den ausgewählten Getränketyp (Standard: Wasser)
    /// Wird über den Picker gewählt.
    @State private var selectedType: DrinkType = .water
    
    /// 🔹 Aufgabe: State für die eingegebene Menge (ml)
    /// Eingabe erfolgt über ein Textfeld mit Zahlentastatur.
    @State private var amount: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                // 🔹 Aufgabe: Auswahlfeld (Picker) für Getränketypen anzeigen
                // Nutzer kann zwischen Wasser, Kaffee, Tee oder Saft wählen.
                Picker("Getränk", selection: $selectedType) {
                    ForEach(DrinkType.allCases) { type in
                        Text(type.rawValue).tag(type)
                    }
                }
                
                // 🔹 Aufgabe: Eingabefeld für Trinkmenge
                // Nur numerische Eingabe (ml) erlaubt.
                TextField("Menge (ml)", text: $amount)
                    .keyboardType(.numberPad)
                
                // 🔹 Aufgabe: Speichern-Button
                // Fügt das Getränk zum heutigen Tag hinzu oder erstellt einen neuen Tag, wenn keiner existiert.
                Button("Speichern") {
                    // Sicherheitsprüfung: Nur positive Zahlen zulassen
                    guard let ml = Int(amount), ml > 0 else { return }
                    
                    // 🔹 Aufgabe: Neues Getränk-Objekt mit aktuellem Datum erzeugen
                    let newDrink = Drink(type: selectedType, amount: ml, time: Date())
                    
                    // 🔹 Aufgabe: Prüfen, ob es bereits einen Tag für heute gibt
                    if let todayIndex = days.firstIndex(where: {
                        Calendar.current.isDate($0.date, inSameDayAs: Date())
                    }) {
                        // Wenn ja → neues Getränk zum heutigen Tag hinzufügen
                        days[todayIndex].drinks.append(newDrink)
                    } else {
                        // Wenn nein → neuen Tag mit aktuellem Getränk anlegen
                        let newDay = Day(date: Date(), drinks: [newDrink])
                        days.append(newDay)
                    }
                    
                    // 🔹 Aufgabe: Sheet nach dem Speichern schließen
                    dismiss()
                }
                // 🔹 Aufgabe: Button-Styling (Apple HIG konform)
                .frame(maxWidth: .infinity)
                .foregroundColor(.white)
                .padding()
                .background(.blue)
                .cornerRadius(10)
            }
            // 🔹 Aufgabe: Navigationstitel für das Formular
            .navigationTitle("Getränk hinzufügen")
        }
    }
}
