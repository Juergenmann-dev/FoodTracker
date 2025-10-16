import SwiftUI

/// Detailansicht für einen einzelnen Eintrag.
/// Zeigt Titel, Kalorien und Datum eines `Entry` im Vollbild an.
struct DetailView: View {
    /// Der ausgewählte Eintrag, dessen Daten angezeigt werden sollen.
    let entry: Entry
    
    var body: some View {
        VStack(spacing: 16) {
            // 🔹 Titel des Eintrags (z. B. „Mittagessen“)
            Text(entry.title)
                .font(.largeTitle.bold())
            
            // 🔹 Kalorienanzeige mit größerer Schrift
            Text("Kalorien: \(entry.calories)")
                .font(.title2)
            
            // 🔹 Datum des Eintrags
            Text(entry.date, style: .date)
                .font(.headline)
                .foregroundColor(.gray)
            
            Spacer() // sorgt für Abstand nach unten
        }
        .padding() // Innenabstand um alle Inhalte
        .navigationTitle("Details") // Titel in der Navigationsleiste
    }
}
