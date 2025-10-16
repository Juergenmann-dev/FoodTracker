import SwiftUI

/// 🔹 Aufgabe: Wiederverwendbare Kartenkomponente erstellen
/// Beschreibung: Stellt ein modernes, „glassy“ UI-Element dar,
/// das als Container für Text, HStacks oder VStacks dient.
/// Wird in DashboardView, WaterTrackerView und DrinkCardView verwendet.
struct ModernCardView<Content: View>: View {
    /// 🔹 Aufgabe: Inhalt der Karte definieren (z. B. Text oder HStack)
    /// Dank @ViewBuilder flexibel für verschiedene Layouts nutzbar.
    let content: Content
    
    /// 🔹 Aufgabe: Initialisierung mit flexiblem Inhalt
    /// Ermöglicht, dass jede Karte ihren eigenen Aufbau besitzt (z. B. Text + Icons).
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        // 🔹 Aufgabe: Gestaltung der Kartenoberfläche
        // Einheitliches Layout mit Rundung, Schatten und Glassmorphism-Stil.
        content
            .padding() // 🔹 Innenabstand um den Karteninhalt
            .background(
                RoundedRectangle(cornerRadius: 20)
                    // 🔹 Halbtransparenter Hintergrund für Glass-Effekt
                    .fill(AppTheme.cardBackground)
                    .background(.ultraThinMaterial)
                    
                    // 🔹 Feiner weißlicher Rand zur Abgrenzung
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.5), lineWidth: 1)
                    )
                    
                    // 🔹 Sanfte Schatten für Tiefeneindruck und Plastizität
                    .shadow(color: .black.opacity(0.05), radius: 6, x: 0, y: 4)  // untere Schattenkante
                    .shadow(color: .white.opacity(0.4), radius: 1, x: 0, y: -1) // subtile Lichtkante oben
            )
            // 🔹 Einheitlicher horizontaler Außenabstand
            .padding(.horizontal)
    }
}
