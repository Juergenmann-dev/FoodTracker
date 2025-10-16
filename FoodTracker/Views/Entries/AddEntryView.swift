import SwiftUI

/// 🔹 Aufgabe: Formular zum Hinzufügen eines neuen Ernährungseintrags
/// Beschreibung: Wird als Sheet geöffnet und fügt nach dem Speichern einen neuen `Entry` hinzu.
/// Diese View ist Bestandteil des FoodTracker-Bereichs.
struct AddEntryView: View {
    /// 🔹 Aufgabe: Binding zur zentralen Liste der Einträge
    /// Nach erfolgreichem Speichern wird der neue Eintrag in dieses Array eingefügt.
    @Binding var entries: [Entry]
    
    /// 🔹 Aufgabe: Zugriff auf die Dismiss-Funktion
    /// Damit wird das Sheet automatisch geschlossen, sobald der Eintrag gespeichert wurde.
    @Environment(\.dismiss) var dismiss
    
    /// 🔹 Aufgabe: State für den Titel des neuen Eintrags
    /// Beispiel: "Frühstück", "Mittagessen", "Snack" etc.
    @State private var title = ""
    
    /// 🔹 Aufgabe: State für Kalorien-Eingabe
    /// Wird als Text eingegeben und später in eine ganze Zahl (`Int`) umgewandelt.
    @State private var calories = ""
    
    /// 🔹 Aufgabe: State für das Datum des Eintrags
    /// Standardwert ist das aktuelle Tagesdatum.
    @State private var date = Date()
    
    var body: some View {
        NavigationStack {
            ZStack {
                // 🔹 Aufgabe: Hintergrundgestaltung
                // Linearer Farbverlauf aus AppTheme (hell, freundlich, Apple-HIG-konform)
                LinearGradient.sunnyVitality.ignoresSafeArea()
                
                VStack {
                    // 🔹 Aufgabe: Titel der Ansicht
                    // Nutzt die Gradient-Schrift aus AppTheme
                    Text("Neuer Eintrag")
                        .gradientTitleStyle()
                        .padding(.top, 12)
                    
                    // 🔹 Aufgabe: Formular mit Eingabefeldern für neue Einträge
                    Form {
                        // 🔹 Aufgabe: Eingabefeld für den Titel des Eintrags
                        // Benutzer kann hier z. B. „Frühstück“ oder „Abendessen“ eingeben
                        TextField("Titel", text: $title)
                        
                        // 🔹 Aufgabe: Eingabefeld für Kalorien
                        // Tastatur ist auf numerische Eingabe beschränkt
                        TextField("Kalorien", text: $calories)
                            .keyboardType(.numberPad)
                        
                        // 🔹 Aufgabe: Auswahl des Datums für den Eintrag
                        // DatePicker-Komponente mit Kalenderansicht
                        DatePicker("Datum", selection: $date, displayedComponents: .date)
                        
                        // 🔹 Aufgabe: Speichern-Button
                        // Fügt den neuen Eintrag hinzu, wenn alle Eingaben gültig sind
                        Button("Speichern") {
                            // 🔹 Aufgabe: Eingabeprüfung (Titel darf nicht leer sein, Kalorien muss Zahl sein)
                            if let kcal = Int(calories), !title.isEmpty {
                                // 🔹 Aufgabe: Neues Entry-Objekt erstellen
                                let newEntry = Entry(title: title, date: date, calories: kcal)
                                
                                // 🔹 Aufgabe: Entry der Liste hinzufügen
                                entries.append(newEntry)
                                
                                // 🔹 Aufgabe: Sheet schließen (automatisch)
                                dismiss()
                            }
                        }
                        // 🔹 Aufgabe: Design und Stil des Speichern-Buttons
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                        .padding()
                        .background(AppTheme.primary)
                        .cornerRadius(10)
                        .shadow(color: AppTheme.primary.opacity(0.4), radius: 6, y: 3)
                    }
                    // 🔹 Aufgabe: Entfernt den grauen Standard-Hintergrund der SwiftUI-Form
                    .scrollContentBackground(.hidden)
                }
            }
        }
    }
}
