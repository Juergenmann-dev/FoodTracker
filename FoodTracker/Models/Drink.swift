import Foundation

enum DrinkType: String, CaseIterable, Identifiable {
    case water = "Wasser"
    case coffee = "Kaffee"
    case tea = "Tee"
    case juice = "Saft"
    
    var id: String { self.rawValue }
}

struct Drink: Identifiable, Hashable {
    var id = UUID()
    var type: DrinkType
    var amount: Int // ml
    var time: Date
}
