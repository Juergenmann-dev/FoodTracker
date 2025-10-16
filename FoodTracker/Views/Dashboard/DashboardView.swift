import SwiftUI

/// 🔹 Aufgabe: Dashboard-Ansicht erstellen
/// Beschreibung: Übersicht über die wichtigsten Tagesdaten.
/// Zeigt die heutige Kalorienbilanz, Wasseraufnahme und die letzten Einträge an.
struct DashboardView: View {
    /// 🔹 Aufgabe: Zugriff auf die Liste aller Einträge (Binding)
    /// Wird verwendet, um aktuelle Kalorienwerte zu berechnen und anzuzeigen.
    @Binding var entries: [Entry]
    
    /// 🔹 Aufgabe: Berechnung der heutigen Kalorien
    /// Filtert alle Einträge, die am aktuellen Tag erstellt wurden, und summiert deren Kalorien.
    var todaysCalories: Int {
        entries
            .filter { Calendar.current.isDateInToday($0.date) } // Nur heutige Einträge
            .map { $0.calories }                                // Extrahiere Kalorienwerte
            .reduce(0, +)                                       // Summiere sie auf
    }
    
    var body: some View {
        VStack(spacing: 0) {
            
            // 🔹 Aufgabe: Titelbereich im einheitlichen Gradient-Stil
            // Wird in allen Tabs (Dashboard, Einträge, Wasser) gleich verwendet.
            Text("Dashboard")
                .gradientTitleStyle()
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.top, AppTheme.unifiedTitleOffset) // 🔹 Aufgabe: Einheitlicher Titelabstand aus AppTheme
                .padding(.bottom, 8)
            
            // 🔹 Aufgabe: Scrollbarer Hauptinhalt
            // Ermöglicht vertikales Scrollen bei kleineren Geräten.
            ScrollView(showsIndicators: false) {
                VStack(spacing: 28) {
                    
                    // 🔹 Aufgabe: Kurzbeschreibung unter dem Titel
                    // Erklärt die Bedeutung des Dashboards für den Nutzer.
                    Text("Deine heutige Kalorienbilanz und Wasseraufnahme auf einen Blick.")
                        .font(.subheadline)
                        .foregroundColor(AppTheme.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                        .padding(.top, 16)
                    
                    // 🔹 Aufgabe: Karte mit heutiger Kalorienanzeige
                    // Darstellung der Summe in einer modernen Karte (ModernCardView)
                    ModernCardView {
                        VStack(spacing: 20) {
                            // 🔹 Aufgabe: Kalorienwert dynamisch einfärben
                            // Farben ändern sich je nach Wert (grün–gelb–orange–rot)
                            Text("\(todaysCalories) kcal")
                                .font(.system(size: 56, weight: .bold, design: .rounded))
                                .foregroundStyle(AppTheme.calorieColor(for: todaysCalories))
                                .shadow(color: .black.opacity(0.25), radius: 10, y: 6)
                            
                            // 🔹 Aufgabe: Untertitel zur Klarstellung der Zahl
                            Text("heute konsumiert")
                                .font(.headline)
                                .foregroundColor(AppTheme.textSecondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                    }
                    .padding(.top, 10)
                    
                    // 🔹 Aufgabe: Letzte Einträge anzeigen
                    // Listet die drei neuesten Einträge des Benutzers auf.
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Letzte Einträge")
                            .font(.headline)
                            .foregroundColor(AppTheme.textPrimary)
                            .padding(.horizontal)
                        
                        // 🔹 Aufgabe: Zeilenweise Darstellung über EntryRowView
                        // Nutzt die Unterkomponente zur konsistenten Anzeige der Einträge.
                        ForEach(entries.prefix(3)) { entry in
                            EntryRowView(entry: entry)
                                .padding(.horizontal)
                        }
                    }
                    
                    // 🔹 Aufgabe: Zusätzlicher unterer Abstand für ScrollView
                    // Verhindert, dass das letzte Element zu dicht am unteren Rand sitzt.
                    Spacer(minLength: 60)
                }
                .padding(.bottom, 16)
            }
        }
        // 🔹 Aufgabe: Hintergrundgestaltung mit hellem Verlauf
        // Nutzt den definierten Gradient aus AppTheme für eine frische, moderne Optik.
        .background(LinearGradient.sunnyVitality.ignoresSafeArea())
    }
}
