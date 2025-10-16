import SwiftUI

/// 🔹 Aufgabe: Gemeinsames Farb- und Designsystem für die gesamte App
/// Beschreibung: Definiert Farben, Verläufe, Schatten und Textstile.
/// Wird in allen Views (Dashboard, Entries, WaterTracker) genutzt.
struct AppTheme {
    // MARK: - Farbpalette
    /// 🔹 Aufgabe: Zentrale Farbauswahl definieren
    /// Farben werden als Hex-Werte initialisiert, um konsistente Gestaltung zu gewährleisten.
    static let primary = Color(hex: "#00C6AE")       // Hauptakzentfarbe (Türkisgrün)
    static let secondary = Color(hex: "#FFB703")     // Sekundärfarbe (Sonnengelb)
    static let blueWater = Color(hex: "#009BFF")     // Blau für Wasseranzeigen
    static let background = Color(hex: "#F5F7FA")    // Standardhintergrundfarbe
    static let cardBackground = Color.white.opacity(0.55) // Halbtransparenter Kartenhintergrund
    static let textPrimary = Color(hex: "#1B1B1B")   // Hauptschriftfarbe (dunkel)
    static let textSecondary = Color(hex: "#6B7280") // Sekundäre Schriftfarbe (grau)

    // MARK: - Layout-Konstanten
    /// 🔹 Aufgabe: Einheitliche Layoutwerte für alle Screens
    /// Verhindert optische Unterschiede zwischen Dashboard, Entries und Wasseransicht.
    static let unifiedTitleOffset: CGFloat = 70      // Einheitlicher vertikaler Abstand der Überschriften

    // MARK: - Effekte
    /// 🔹 Aufgabe: Definiert optische Akzente und Tiefeneffekte
    static let glow = Color(hex: "#00E0D5").opacity(0.45) // Glüheffektfarbe für leuchtende Akzente
    static let softShadow = Color.black.opacity(0.08)     // Weicher Schatteneffekt für Karten und Buttons

    // MARK: - Gradients
    /// 🔹 Aufgabe: Farbverläufe zur Akzentuierung von UI-Elementen
    /// Wird z. B. für Buttons, ProgressViews oder Titel-Overlays verwendet.
    static let accentGradient = LinearGradient(
        colors: [Color(hex: "#00C6AE"), Color(hex: "#007B83")],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    // → Verlauf von hellem zu dunklem Türkis, z. B. für Buttons oder Highlights

    // MARK: - Dynamische Kalorienfarbgebung
    /// 🔹 Aufgabe: Dynamische Farbverläufe je nach Kalorienanzahl berechnen
    /// Wird im Dashboard verwendet, um hohe Werte mit warmen Farben hervorzuheben.
    static func calorieColor(for calories: Int) -> LinearGradient {
        // Gibt einen Farbverlauf zurück, der abhängig von der Kalorienmenge die Intensität ändert:
        // Grün → Gelb → Orange → Rot, je nach Höhe der aufgenommenen Kalorien.
        let gradient: [Color]
        switch calories {
        case 0..<1200:
            gradient = [Color.green.opacity(0.9), Color.yellow.opacity(0.7)]
        case 1200..<2000:
            gradient = [Color.yellow, Color.orange]
        case 2000..<2500:
            gradient = [Color.orange, Color.red.opacity(0.85)]
        default:
            gradient = [Color.red, Color.red.opacity(0.7)]
        }
        return LinearGradient(colors: gradient, startPoint: .leading, endPoint: .trailing)
    }
}

// MARK: - Hex Color Initializer
/// 🔹 Aufgabe: Initialisierung von SwiftUI-Farben mit Hex-Strings ermöglichen
/// Diese Erweiterung erlaubt es, Webfarben (z. B. "#FF5733") direkt im Code zu nutzen.
extension Color {
    /// Ermöglicht die Initialisierung einer SwiftUI-Farbe mit einem Hex-String (z. B. "#FF5733").
    /// Unterstützt die Syntax mit oder ohne „#“ am Anfang.
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#") // Entfernt optional das führende „#“
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb) // Liest den Hexwert in einen UInt64-Wert
        let r = Double((rgb >> 16) & 0xFF) / 255.0 // Rotanteil
        let g = Double((rgb >> 8) & 0xFF) / 255.0  // Grünanteil
        let b = Double(rgb & 0xFF) / 255.0         // Blauanteil
        self.init(red: r, green: g, blue: b)       // Erstellt die SwiftUI-Farbe
    }
}

// MARK: - Hintergrund-Verläufe
/// 🔹 Aufgabe: Einheitliche Hintergrund-Designs bereitstellen
/// Diese Gradients werden in allen Screens für visuelle Konsistenz verwendet.
extension LinearGradient {
    /// Weicher, heller Hintergrundverlauf mit warmen Tönen
    /// – vermittelt eine vitale, sonnige Stimmung.
    static let sunnyVitality = LinearGradient(
        colors: [
            Color(hex: "#FFFDF8"),
            Color(hex: "#FFF8E8"),
            Color(hex: "#EFFFF8")
        ],
        startPoint: .top,
        endPoint: .bottom
    )
    
    /// Violetter Titelverlauf für Überschriften (leicht transparent)
    /// – sorgt für einen modernen, energetischen Look.
    static let titlePurple = LinearGradient(
        colors: [
            Color(hex: "#C084FC").opacity(0.7),
            Color(hex: "#A855F7").opacity(0.65),
            Color(hex: "#7C3AED").opacity(0.6)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

// MARK: - View Modifier für Titel
/// 🔹 Aufgabe: Einheitlichen Überschriftenstil für alle Views definieren
/// Wird z. B. in DashboardView, EntryListView und WaterTrackerView verwendet.
extension View {
    /// Gestaltet Überschriften mit einem violetten Farbverlauf, leichtem Glanzeffekt und sanftem Schatten.
    /// - Schrift: Rund, fett, 32 pt
    /// - Overlay: Heller Glanz von oben nach unten
    /// - Schatten: Dezent violett für Tiefe
    func gradientTitleStyle() -> some View {
        self
            .font(.system(size: 32, weight: .bold, design: .rounded))
            .foregroundStyle(LinearGradient.titlePurple)
            .overlay(
                LinearGradient(
                    colors: [Color.white.opacity(0.2), .clear],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .mask(self) // Wendet den Glanzeffekt nur auf die Textform an
            )
            .shadow(color: Color.purple.opacity(0.1), radius: 4, y: 2)
    }
}
