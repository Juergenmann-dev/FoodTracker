import SwiftUI

/// 🔹 Aufgabe: Karte für ein einzelnes Getränk erstellen
/// Beschreibung: Zeigt Getränketyp, Menge und Symbol in einer modernen Kartenoptik.
/// Wird innerhalb der WaterTrackerView verwendet.
struct DrinkCardView: View {
    /// 🔹 Aufgabe: Übergabe eines Getränks an die Karte
    /// Das Objekt enthält Typ, Menge und Zeitpunkt.
    let drink: Drink
    
    var body: some View {
        // 🔹 Aufgabe: Einheitliches Kartendesign verwenden
        // Die ModernCardView sorgt für Schatten, abgerundete Ecken und Glassmorphism-Stil.
        ModernCardView {
            HStack {
                // 🔹 Aufgabe: Symbol darstellen (Tropfen-Symbol)
                // Visuelle Kennzeichnung des Getränks mit sanftem Schatten und Hintergrund.
                Image(systemName: "drop.fill")
                    .foregroundColor(AppTheme.blueWater) // Akzentfarbe Blau aus AppTheme
                    .font(.system(size: 18, weight: .semibold))
                    .frame(width: 36, height: 36)
                    .background(
                        // 🔹 Aufgabe: Kreisförmiger Hintergrund hinter dem Symbol
                        Circle()
                            .fill(AppTheme.blueWater.opacity(0.12)) // Transparenter blauer Hintergrund
                            .shadow(
                                color: AppTheme.blueWater.opacity(0.25), // Schatten für Tiefe
                                radius: 5, x: 0, y: 2
                            )
                    )
                
                // 🔹 Aufgabe: Getränketyp anzeigen
                // Beispiel: Wasser, Kaffee, Tee, Saft
                Text(drink.type.rawValue)
                    .font(.system(size: 17, weight: .medium, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                
                Spacer()
                
                // 🔹 Aufgabe: Menge in Millilitern anzeigen
                // Zeigt die getrunkene Menge in ml mit farblicher Hervorhebung.
                Text("\(drink.amount) ml")
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .foregroundColor(AppTheme.primary)
            }
        }
    }
}
