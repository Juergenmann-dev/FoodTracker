import Foundation

/// 🔹 Aufgabe: Model für einen Tag erstellen
/// Beschreibung: Speichert das Datum, Trinkziel und alle konsumierten Getränke.
/// Wird in WaterTrackerView verwendet, um Tagesfortschritt zu berechnen.
struct Day: Identifiable, Hashable {
    /// 🔹 Aufgabe: Eindeutige ID für jeden Tag
    var id = UUID()
    
    /// 🔹 Aufgabe: Datum des jeweiligen Tages
    var date: Date
    
    /// 🔹 Aufgabe: Tägliches Trinkziel (Standard: 2000 ml)
    var goal: Int = 2000
    
    /// 🔹 Aufgabe: Array mit allen Getränken des Tages
    var drinks: [Drink] = []
    
    /// 🔹 Aufgabe: Gesamte getrunkene Menge berechnen
    var totalDrunk: Int {
        drinks.reduce(0) { $0 + $1.amount }
    }
    
    /// 🔹 Aufgabe: Fortschritt (0.0–1.0) anhand des Ziels berechnen
    var progress: Double {
        Double(totalDrunk) / Double(goal)
    }
}
