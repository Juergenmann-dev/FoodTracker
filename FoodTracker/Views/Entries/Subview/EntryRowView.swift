import SwiftUI

/// 🔹 Aufgabe: Unterkomponente für die Anzeige eines einzelnen Eintrags in der Liste
/// Beschreibung: Zeigt Titel, Datum und Kalorien eines Ernährungseintrags.
/// Wird in der EntryListView und DashboardView verwendet.
struct EntryRowView: View {
    /// 🔹 Aufgabe: Übergabe eines einzelnen Entry-Objekts
    /// Enthält Titel, Datum und Kalorienwert.
    let entry: Entry
    
    var body: some View {
        HStack {
            // 🔹 Aufgabe: Linke Spalte – Titel und Datum des Eintrags anzeigen
            VStack(alignment: .leading, spacing: 4) {
                // 🔹 Aufgabe: Titel des Eintrags darstellen (z. B. „Frühstück“)
                Text(entry.title)
                    .font(.headline)
                
                // 🔹 Aufgabe: Datum formatieren und in kleinerer Schrift anzeigen
                Text(entry.date, style: .date)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            // 🔹 Aufgabe: Rechte Spalte – Kalorienwert darstellen
            // Zeigt die Kalorienzahl und Einheit (kcal) farblich abgesetzt an.
            Text("\(entry.calories) kcal")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        // 🔹 Aufgabe: Vertikaler Innenabstand für bessere Lesbarkeit der Zeilen
        .padding(.vertical, 6)
    }
}
