import SwiftUI

/// 🔹 Aufgabe: Hauptansicht für die Anzeige aller gespeicherten Ernährungseinträge
/// Beschreibung: Zeigt alle gespeicherten `Entry`-Objekte in einer Liste an.
/// Enthält Navigation, Löschfunktion und ein Sheet zum Hinzufügen neuer Einträge.
struct EntryListView: View {
    /// 🔹 Aufgabe: Binding zur zentralen Eintragsliste
    /// Änderungen in dieser View (z. B. Hinzufügen/Löschen) wirken sich direkt auf die Hauptliste in der MainView aus.
    @Binding var entries: [Entry]
    
    /// 🔹 Aufgabe: State-Variable zur Steuerung der Sheet-Anzeige
    /// Wird auf true gesetzt, wenn der Benutzer den Hinzufügen-Button tippt.
    @State private var showAddEntry = false
    
    var body: some View {
        VStack(spacing: 0) {
            // 🔹 Aufgabe: Überschrift „Einträge“ im App-Design
            // Einheitliche Gradient-Typografie aus AppTheme.swift
            Text("Einträge")
                .gradientTitleStyle()
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.top, AppTheme.unifiedTitleOffset) // 🔹 Einheitlicher Titelabstand in allen Tabs
                .padding(.bottom, 8)
            
            // 🔹 Aufgabe: Liste aller vorhandenen Einträge anzeigen
            // SwiftUI-Liste mit dynamischer ForEach-Struktur
            List {
                ForEach(entries) { entry in
                    // 🔹 Aufgabe: Navigation zur Detailansicht bei Antippen eines Eintrags
                    NavigationLink(destination: DetailView(entry: entry)) {
                        // 🔹 Aufgabe: Darstellung einer einzelnen Zeile über SubView (EntryRowView)
                        EntryRowView(entry: entry)
                    }
                }
                // 🔹 Aufgabe: Swipe-to-Delete Funktion
                // Ermöglicht das Löschen eines Eintrags durch Wischen von rechts nach links
                .onDelete { indexSet in
                    entries.remove(atOffsets: indexSet)
                }
            }
            // 🔹 Aufgabe: Hintergrund der Liste anpassen
            // Entfernt den Standard-Grauton, um den App-Hintergrundgradienten sichtbar zu machen
            .scrollContentBackground(.hidden)
        }
        // 🔹 Aufgabe: Einheitlicher App-Hintergrund mit Farbverlauf
        // Verwendet denselben hellen Verlauf wie Dashboard und WaterTrackerView
        .background(LinearGradient.sunnyVitality.ignoresSafeArea())
        
        // 🔹 Aufgabe: Toolbar hinzufügen (Button oben rechts)
        // Nach Apple HIG soll der Plus-Button in der Navigationsleiste oben rechts sitzen
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showAddEntry.toggle() }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundColor(AppTheme.primary)
                        .shadow(color: AppTheme.primary.opacity(0.3), radius: 4, y: 2)
                }
            }
        }
        
        // 🔹 Aufgabe: Sheet anzeigen, wenn Benutzer neuen Eintrag hinzufügen möchte
        // Öffnet AddEntryView.swift und übergibt die Binding-Liste `entries`
        .sheet(isPresented: $showAddEntry) {
            AddEntryView(entries: $entries)
        }
    }
}
