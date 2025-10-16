# 📘 Datei 2: Wochenarbeit.md


# 📅 Wochenarbeit – FoodTracker & WaterBalance

**Zeitraum:** 1 Woche  |  **Framework:** SwiftUI (iOS 18.5+)  
**Entwickler:** Jürgen Mann  

---

## 🎯 Projektziel
Umsetzung einer App zur Erfassung von Kalorien und Wasseraufnahme  
in einer einheitlichen, leicht bedienbaren UI nach Apple HIG.

---

## 🧩 Ablauf und Phasen

### Tag 1–2: Grundstruktur
- Ordnerstruktur (Model / View / Shared) angelegt  
- Modelle `Entry`, `Drink`, `Day` erstellt  
- Navigation in `MainView` mit Tabbar umgesetzt  

### Tag 3: Entry-Bereich
- `EntryListView` mit Liste und Swipe-to-Delete erstellt  
- `AddEntryView` (Formular + Sheet + Speichern)  
- `DetailView` für Einzelansicht  

### Tag 4: Dashboard
- `DashboardView` zeigt heutige Kalorien + 3 letzte Einträge  
- Berechnung über Filterung nach Datum  

### Tag 5: WaterTracker
- Modelle für Tage und Getränke integriert  
- `WaterTrackerView` + `AddDrinkView` + `DrinkCardView` fertiggestellt  
- Fortschrittsbalken über `CustomProgressView` eingebaut  

---

## 🎨 Design & UI
- Einheitliches Design durch `AppTheme.swift`  
- „Glassy“ Karten über `ModernCardView`  
- Blaue Fortschrittsleiste über `CustomProgressView`  
- Gradient-Titel über `.gradientTitleStyle()`  
- Hintergrund: `LinearGradient.sunnyVitality`  

---

## 📈 Ergebnisse
- Dashboard, Einträge und Wasser funktionieren getrennt und stabil  
- UI ist visuell ausgeglichen und nach Apple-HIG  
- Alle Lernaufgaben wurden im Code kommentiert und umgesetzt  

---

## 💡 Erkenntnisse
- Klare Trennung von Models und Views macht den Code wartbar  
- Ein zentrales Designsystem spart Zeit bei späteren Anpassungen  
- Visuelle Konsistenz ist entscheidend für App-Ruhe  
- Mit Sheets und NavigationLinks lassen sich komplexe Flows einfach aufbauen  

---

## ✅ Abschluss
Das Projekt ist funktionsfähig und übersichtlich.  
Kein Code wurde redundant oder unnötig kopiert.  
Alle Funktionen entsprechen den gegebenen Aufgaben.  
Die Dokumentation bildet den realen Stand des Codes ab.
