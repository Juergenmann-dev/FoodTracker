import SwiftUI

/// Ein generischer Container, der sicherstellt, dass der gesamte Inhalt
/// immer am oberen Bildschirmrand (y = 0) ausgerichtet wird –
/// auch wenn der übergeordnete View (z. B. ZStack oder ScrollView) sonst
/// Inhalte mittig oder weiter unten platzieren würde.
struct TopAlignedContainer<Content: View>: View {
    /// Closure, die den eigentlichen Inhalt des Containers liefert.
    /// Verwendung: `TopAlignedContainer { <deine Views> }`
    let content: () -> Content
    
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .top) {
                // Inhalt wird im ZStack platziert, immer am oberen Rand ausgerichtet.
                content()
            }
            // Erzwingt, dass die Inhalte exakt bei y = 0 starten,
            // und sich über die volle Breite und Höhe des verfügbaren Bereichs erstrecken.
            .frame(width: geo.size.width,
                   height: geo.size.height,
                   alignment: .top)
            
            // Ignoriert Safe Area am oberen Bildschirmrand
            // → verhindert ungewollte Abstände z. B. unter der Dynamic Island oder Statusbar.
            .ignoresSafeArea(edges: [.top])
        }
    }
}
