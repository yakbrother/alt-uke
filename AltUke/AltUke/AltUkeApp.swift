import SwiftUI

@main
struct AltUkeApp: App {
    @State private var tuningManager = TuningManager()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(tuningManager)
        }
    }
}
