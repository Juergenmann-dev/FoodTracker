import Foundation

/// 🔹 Aufgabe: Struct „Entry“ anlegen (Identifiable)
/// Beschreibung: Repräsentiert einen Ernährungseintrag mit Titel, Datum und Kalorien.
/// Wird in EntryListView, AddEntryView und DashboardView verwendet.
struct Entry: Identifiable {
    /// 🔹 Aufgabe: Eindeutige ID für jedes Entry-Objekt
    var id = UUID().uuidString

    /// 🔹 Aufgabe: Titel des Eintrags (z. B. „Mittagessen“)
    var title: String

    /// 🔹 Aufgabe: Datum der Mahlzeit
    var date: Date

    /// 🔹 Aufgabe: Kalorienwert des Eintrags
    var calories: Int
}
