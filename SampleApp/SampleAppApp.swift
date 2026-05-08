import SwiftUI
import MyLibrary

@main
struct SampleAppApp: App {

    init() {
        // Boot the Google Mobile Ads SDK once at process start. Adapter
        // status is logged in DEBUG builds; see GAMInitializer.
        GAMInitializer.start()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
