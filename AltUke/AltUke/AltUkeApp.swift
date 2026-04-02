import SwiftUI

@main
struct AltUkeApp: App {
    @State private var tuningManager = TuningManager()
    @State private var storeManager = StoreManager()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(tuningManager)
                .environment(storeManager)
                .tint(GothicTheme.Colors.gold)
        }
    }
}
