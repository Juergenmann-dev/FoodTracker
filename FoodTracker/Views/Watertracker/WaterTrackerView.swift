import SwiftUI

/// 🔹 Aufgabe: Hauptansicht für die Wasserbilanz erstellen
/// Beschreibung: Zeigt das tägliche Trinkziel, den Fortschritt und die getrunkenen Getränke.
/// Ermöglicht das Hinzufügen neuer Getränke über ein modales Sheet.
struct WaterTrackerView: View {
    /// 🔹 Aufgabe: State für die Liste der Tage mit Getränken und Zielwerten
    /// Enthält Dummy-Daten als Beispiel und dient als zentrale Datenquelle.
    @State private var days: [Day] = [
        Day(date: Date(), goal: 2000, drinks: [
            Drink(type: .water, amount: 250, time: Date()),
            Drink(type: .coffee, amount: 200, time: Date())
        ])
    ]
    
    /// 🔹 Aufgabe: State zur Steuerung der Sheet-Anzeige
    /// Wird true, wenn der Benutzer auf den Plus-Button tippt.
    @State private var showAddDrink = false
    
    var body: some View {
        VStack(spacing: 0) {
            // 🔹 Aufgabe: Titel der Wassertracking-Ansicht
            // Einheitlicher Gradient-Stil gemäß AppTheme (gleicher Stil wie Dashboard & Entries)
            Text("Wasser Balance")
                .gradientTitleStyle()
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.top, AppTheme.unifiedTitleOffset)
                .padding(.bottom, 8)
            
            // 🔹 Aufgabe: Scrollbarer Inhaltsbereich
            // Ermöglicht flexible Darstellung auf allen iPhone-Größen.
            ScrollView {
                VStack(alignment: .center, spacing: 24) {
                    
                    // 🔹 Aufgabe: Beschreibungstext mit Tagesziel
                    // Informiert Nutzer über das empfohlene Trinkziel.
                    Text("Tägliches Ziel: 2000 ml Wasser für optimale Hydration.")
                        .font(.subheadline)
                        .foregroundColor(AppTheme.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    // 🔹 Aufgabe: Fortschrittskarte für den aktuellen Tag
                    // Zeigt Gesamtmenge, Prozentsatz und Fortschrittsbalken.
                    if let today = days.first {
                        ModernCardView {
                            VStack(alignment: .leading, spacing: 14) {
                                HStack {
                                    // 🔹 Symbol mit Wasserfarbe
                                    // Visuelle Kennzeichnung (Tropfen-Icon) für Flüssigkeitsaufnahme.
                                    Image(systemName: "drop.fill")
                                        .foregroundColor(AppTheme.blueWater)
                                        .shadow(color: AppTheme.blueWater.opacity(0.25),
                                                radius: 4, y: 2)
                                    
                                    // 🔹 Aufgabe: Anzeige der Gesamtmenge
                                    // Zeigt die aktuell getrunkene Flüssigkeitsmenge in ml.
                                    Text("\(today.totalDrunk) ml")
                                        .font(.title2.bold())
                                        .foregroundColor(AppTheme.textPrimary)
                                    
                                    Spacer()
                                    
                                    // 🔹 Aufgabe: Prozentuale Fortschrittsanzeige
                                    // Berechnet aus `today.progress` und zeigt den Wert als Prozent.
                                    Text("\(Int(today.progress * 100)) %")
                                        .foregroundColor(AppTheme.textSecondary)
                                }
                                
                                // 🔹 Aufgabe: Benutzerdefinierter Fortschrittsbalken
                                // Visuelle Darstellung des täglichen Fortschritts (CustomProgressView)
                                CustomProgressView(progress: today.progress)
                                    .padding(.top, 4)
                            }
                        }
                    }
                    
                    // 🔹 Aufgabe: Liste der Tage mit Getränken
                    // Zeigt alle gespeicherten Tage und deren Getränke-Einträge.
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(days) { day in
                            // 🔹 Aufgabe: Abschnittsüberschrift mit Datum des Tages
                            // Verwendet SwiftUI `Section` mit formatiertem Datum als Header.
                            Section(
                                header: Text(day.date, style: .date)
                                    .font(.headline)
                                    .foregroundColor(AppTheme.textSecondary)
                                    .padding(.horizontal)
                            ) {
                                // 🔹 Aufgabe: Auflistung aller Getränke pro Tag
                                // Darstellung über DrinkCardView (SubView für jedes Getränk)
                                ForEach(day.drinks) { drink in
                                    DrinkCardView(drink: drink)
                                }
                            }
                        }
                    }
                }
                .padding(.vertical)
            }
        }
        // 🔹 Aufgabe: Hintergrundgestaltung mit Farbverlauf
        // Gleicher Gradient wie in Dashboard und Entries für visuelle Konsistenz.
        .background(LinearGradient.sunnyVitality.ignoresSafeArea())
        
        // 🔹 Aufgabe: Toolbar mit Plus-Button (nach Apple HIG oben rechts)
        // Öffnet das Sheet zum Hinzufügen neuer Getränke.
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    // 🔹 Aufgabe: Sheet-Trigger für „AddDrinkView“
                    // Setzt State `showAddDrink` auf true.
                    showAddDrink.toggle()
                } label: {
                    // 🔹 Aufgabe: Button-Design (Tropfensymbol in Wasserfarbe)
                    Image(systemName: "plus.circle.fill")
                        .foregroundColor(AppTheme.blueWater)
                        .font(.title2)
                        .shadow(color: AppTheme.blueWater.opacity(0.3),
                                radius: 5, y: 2)
                }
                // 🔹 Aufgabe: Sheet-Modifier
                // Präsentiert AddDrinkView, sobald `showAddDrink == true`.
                .sheet(isPresented: $showAddDrink) {
                    AddDrinkView(days: $days)
                }
            }
        }
    }
}
