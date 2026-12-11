import SwiftUI
import Foundation

struct PawseApp: App {
    var body: some Scene {
        WindowGroup {
            Text("Hello, SwiftUI!")
                .frame(width: 300, height: 200)
        }
    }
}

// adds a dock icon and makes the app focused
NSApplication.shared.setActivationPolicy(.regular)
NSApplication.shared.activate(ignoringOtherApps: true)
PawseApp.main()
