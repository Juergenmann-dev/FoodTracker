# 📘 Projekt Dokumentation – FoodTracker & WaterBalance

**Autor:** Jürgen Mann  
**Zeitraum:** Oktober 2025  
**Framework:** SwiftUI (iOS 18.5 +)  

---

## 🎯 Projektbeschreibung
Die App **„FoodTracker & WaterBalance“** kombiniert Kalorien- und Wassertracking in einer klar strukturierten SwiftUI-Oberfläche.  
Sie ermöglicht das Erfassen von Mahlzeiten und Getränken und zeigt den aktuellen Tagesfortschritt übersichtlich an.  
Alle Elemente orientieren sich am Apple-HIG-Design (Human Interface Guidelines).

**Funktionen:**
- Dashboard mit Tageskalorienanzeige  
- Liste aller Einträge mit Swipe-to-Delete  
- Sheet zum Hinzufügen neuer Einträge  
- Detailansicht einzelner Einträge  
- Wasser-Tracker mit Tagesfortschritt und Getränkeliste  
- Einheitliches Farbsystem über `AppTheme.swift`  

---

## 🧩 Architektur
Alle Views sind über eine zentrale **MainView** mit einer benutzerdefinierten Tabbar verbunden.  
Die Tabbar wechselt zwischen Dashboard, Einträgen und Wasser-Tracking.

**Struktur:**
FoodTrackerApp.swift  
└── MainView.swift  
  ├── DashboardView  
  ├── EntryListView → AddEntryView → DetailView  
  └── WaterTrackerView → AddDrinkView  

Daten werden per `@State` und `@Binding` verwaltet.  
Es gibt kein externes Speichersystem; alle Daten liegen im Arbeitsspeicher.  
Modelle sind getrennt im Ordner **Models**, die UI-Dateien im Ordner **Views**.

---

## 🗂️ Aufbau des Projekts
Models:  
- Entry.swift – enthält Titel, Datum und Kalorien  
- Drink.swift – definiert Getränketyp, Menge, Zeit  
- Day.swift – fasst Getränke eines Tages zusammen  

Views:  
- DashboardView.swift – Übersicht über Kalorien und Einträge  
- EntryListView.swift – Liste mit Swipe-Löschung  
- AddEntryView.swift – Formular zum Hinzufügen neuer Einträge  
- DetailView.swift – zeigt Details eines Eintrags  
- WaterTrackerView.swift – Fortschritt und Getränkeliste  
- AddDrinkView.swift – Sheet zum Hinzufügen von Getränken  
- DrinkCardView.swift / EntryRowView.swift – UI-Unterkomponenten  

Shared Components:  
- AppTheme.swift – Farben, Gradients, Typografie  
- ModernCardView.swift – „Glassy“ Kartenhintergründe  
- customProgressView.swift – blauer Fortschrittsbalken  
- Shared.swift – Top-Alignment Container  

---

## 🧱 Modelle
Entry.swift  
→ enthält `id`, `title`, `date`, `calories`  

Drink.swift  
→ definiert Getränketypen (Wasser, Kaffee, Tee, Saft)  

Day.swift  
→ speichert `date`, `goal`, `drinks`  
→ berechnet automatisch `totalDrunk` und `progress`  

Diese Modelle bilden die Grundlage für Food- und Water-Tracker.

---

## 🪶 Views im Überblick
**DashboardView:**  
Zeigt die Kalorien des heutigen Tages und nutzt Filterung nach Datum.  

**EntryListView:**  
Listet alle Einträge auf, erlaubt Löschen per Swipe und öffnet Detailansicht oder Add-Sheet.  

**AddEntryView:**  
Formular mit Textfeld, DatePicker und Speichern-Button.  
Beim Speichern wird ein neuer Eintrag ins Binding-Array eingefügt.  

**DetailView:**  
Zeigt Titel, Kalorien und Datum eines Eintrags an.  

**WaterTrackerView:**  
Anzeige des Trinkziels, Fortschrittsbalken über `CustomProgressView`,  
Getränke-Liste pro Tag und Sheet für neue Einträge.  

**AddDrinkView:**  
Sheet mit Picker für Getränketyp und Textfeld für Menge.  
Beim Speichern wird automatisch ein neuer Tag erstellt, wenn keiner existiert.  

---

## 🎨 Designsystem
Das Design basiert auf `AppTheme.swift`.  
Alle Farben, Gradients und Abstände sind dort definiert.  
Beispiele:  
- `primary` – Türkisgrün  
- `blueWater` – Blau für Wasseranzeigen  
- `sunnyVitality` – heller Verlaufshintergrund  

Weitere Elemente:  
- **ModernCardView** – halbtransparente Karten mit Schatten  
- **CustomProgressView** – animierte Fortschrittsleiste  
- **gradientTitleStyle()** – Titel mit violettem Farbverlauf  

Dieses einheitliche Designsystem sorgt für Ruhe und Wiedererkennbarkeit in der UI.

---

## 🧾 Aufgabenintegration
Alle Aufgaben wurden direkt im Code kommentiert, z. B.:

`// 🔹 Aufgabe: Formular erstellen und speichern`  
`// 🔹 Aufgabe: Fortschritt im WaterTracker berechnen`

Dadurch ist im Projekt jederzeit nachvollziehbar,  
welche Aufgabe an welcher Stelle umgesetzt wurde.

---

## 🎓 Lernziele
- Arbeiten mit @State, @Binding und @Environment  
- Navigation über NavigationStack und NavigationLink  
- Nutzung von Sheets für Eingaben  
- Fortschrittsanzeige über eigene Views  
- Einheitliches Design über ein globales Theme  

---

## ✅ Fazit
Das Projekt **FoodTracker & WaterBalance** besteht aus zwei verbundenen Modulen,  
die gemeinsam eine vollständige Alltags-Tracking-App ergeben.  
Alle Funktionen basieren auf den Lernaufgaben und wurden realistisch umgesetzt.  
Der Code ist klar strukturiert, kommentiert und visuell einheitlich gestaltet.
