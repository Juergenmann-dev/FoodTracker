import SwiftUI

/// 🔹 Aufgabe: Individuelle Fortschrittsanzeige erstellen
/// Beschreibung: Zeigt den Fortschritt z. B. der täglichen Wasseraufnahme an.
/// Nutzt Farbverläufe und Schatten für einen modernen, animierten Look.
struct CustomProgressView: View {
    /// 🔹 Aufgabe: Übergabe des Fortschrittswerts (0.0–1.0)
    /// Wird dynamisch in der WaterTrackerView berechnet.
    var progress: Double
    
    var body: some View {
        ZStack(alignment: .leading) {
            // 🔹 Aufgabe: Hintergrundleiste für den Progress
            // Erzeugt einen hellen, leicht transparenten Balken als Basis.
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    // 🔹 Kontur für den Hintergrundbalken
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                )
                // 🔹 Weicher Schatten für Tiefeneffekt
                .shadow(color: AppTheme.softShadow, radius: 4, x: 0, y: 1)
            
            // 🔹 Aufgabe: Gefüllter Fortschrittsbalken
            GeometryReader { geo in
                let width = geo.size.width * progress // 🔹 Breite proportional zum Fortschritt
                
                RoundedRectangle(cornerRadius: 12)
                    // 🔹 Farbverlauf von Türkis bis Blau
                    // Symbolisiert Wasser und Energie.
                    .fill(
                        LinearGradient(
                            colors: [
                                AppTheme.primary,       // Türkis
                                AppTheme.blueWater,     // Hellblau
                                Color(hex: "#009BFF")   // kräftiger Blauton
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: width)
                    // 🔹 Schimmer- und Glow-Effekt
                    .shadow(color: AppTheme.glow, radius: 8, y: 2)
                    // 🔹 Sanfte Animationsbewegung bei Fortschrittsänderung
                    .animation(.easeOut(duration: 0.35), value: progress)
            }
        }
        // 🔹 Aufgabe: Höhe der gesamten Fortschrittsanzeige festlegen
        // Einheitliche Höhe über alle Karten hinweg
        .frame(height: 12)
    }
}
