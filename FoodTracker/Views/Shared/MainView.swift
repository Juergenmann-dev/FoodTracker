import SwiftUI

/// 🔹 Aufgabe: Zentrale Hauptansicht der App erstellen
/// Beschreibung: Diese View bildet das Grundgerüst des Projekts.
/// Enthält die Tab-Navigation zwischen Dashboard, Einträgen und Wassertracking.
struct MainView: View {
    /// 🔹 Aufgabe: Zentrale Datenquelle für alle Ernährungs-Einträge
    /// Wird an DashboardView und EntryListView weitergegeben (Binding).
    @State private var entries: [Entry] = []
    
    /// 🔹 Aufgabe: Verwaltung des aktiven Tabs
    /// 0 = Dashboard, 1 = Einträge, 2 = Wasser
    @State private var selectedTab = 0
    
    var body: some View {
        // 🔹 Aufgabe: NavigationStack für hierarchische Navigation
        // Ermöglicht Navigation innerhalb der Einträge (z. B. Detailansicht).
        NavigationStack {
            ZStack(alignment: .bottom) {
                
                // 🔹 Aufgabe: Hauptinhalt (je nach aktivem Tab)
                // Jeder Tab lädt seine eigene View – Dashboard, Einträge oder Wasser.
                TopAlignedContainer {
                    Group {
                        switch selectedTab {
                        case 0:
                            // 🔹 Aufgabe: Dashboard mit Tagesstatistik anzeigen
                            DashboardView(entries: $entries)
                            
                        case 1:
                            // 🔹 Aufgabe: Liste aller Einträge anzeigen
                            // Separate NavigationStack, damit Toolbar funktioniert
                            NavigationStack {
                                EntryListView(entries: $entries)
                            }
                            
                        case 2:
                            // 🔹 Aufgabe: Wasser-Tracking-Ansicht laden
                            WaterTrackerView()
                            
                        default:
                            // 🔹 Fallback: Sollte im normalen Betrieb nie auftreten
                            EmptyView()
                        }
                    }
                }
                
                // 🔹 Aufgabe: Einheitlicher Hintergrund
                // Verwendung des hellen Gradients aus AppTheme für Konsistenz.
                .background(LinearGradient.sunnyVitality.ignoresSafeArea())
                .zIndex(0)
                
                // 🔹 Aufgabe: Benutzerdefinierte Tabbar am unteren Bildschirmrand
                // Drei Tabs mit Symbolen, Text und sanfter Animation.
                HStack {
                    tabButton(title: "Dashboard", icon: "chart.bar.fill", index: 0)
                    Spacer()
                    tabButton(title: "Einträge", icon: "list.bullet.rectangle", index: 1)
                    Spacer()
                    tabButton(title: "Wasser", icon: "drop.fill", index: 2)
                }
                // 🔹 Aufgabe: Styling des Tabbar-Containers
                // Halbtransparenter Hintergrund, runde Ecken und Schatten
                .padding(.horizontal, 26)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 28)
                        .fill(Color.white.opacity(0.6))
                        .background(.ultraThinMaterial)
                        .overlay(
                            RoundedRectangle(cornerRadius: 28)
                                .stroke(Color.white.opacity(0.4), lineWidth: 0.8)
                        )
                        .shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 3)
                )
                .padding(.horizontal, 24)
                .padding(.bottom, 12)
                .zIndex(1)
            }
        }
    }
    
    // MARK: - Tabbar Button Builder
    /// 🔹 Aufgabe: Wiederverwendbare Funktion für einzelne Tab-Buttons
    /// Erstellt einen Button mit Icon, Text und animiertem Wechsel beim Aktivieren.
    @ViewBuilder
    func tabButton(title: String, icon: String, index: Int) -> some View {
        Button {
            // 🔹 Aufgabe: Tab-Wechsel mit sanfter Animation
            withAnimation(.easeInOut(duration: 0.25)) {
                selectedTab = index
            }
        } label: {
            VStack(spacing: 6) {
                // 🔹 Aufgabe: Symbol (SF Symbol) für Tab
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(
                        selectedTab == index ? AppTheme.primary : AppTheme.textSecondary
                    )
                
                // 🔹 Aufgabe: Beschriftung unterhalb des Symbols
                Text(title)
                    .font(.caption)
                    .fontWeight(selectedTab == index ? .semibold : .regular)
                    .foregroundColor(
                        selectedTab == index ? AppTheme.primary : AppTheme.textSecondary
                    )
            }
            // 🔹 Aufgabe: Layout und visuelles Feedback
            // Aktiver Tab leicht hervorgehoben, inaktive transparent
            .frame(maxWidth: .infinity)
            .padding(.vertical, 4)
            .background(
                selectedTab == index ? Color.white.opacity(0.3) : Color.clear
            )
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(
                color: selectedTab == index ? AppTheme.primary.opacity(0.25) : .clear,
                radius: 4, x: 0, y: 2
            )
        }
    }
}
