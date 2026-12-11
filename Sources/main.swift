import Foundation
import SwiftUI

struct PawseApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
                .tint(.Mocha.mauve)
                .foregroundStyle(Color.Mocha.text)
                .background(Color.Mocha.base)
                .fontDesign(.monospaced)
        }.windowStyle(.hiddenTitleBar)
    }
}

// adds a dock icon and makes the app focused
NSApplication.shared.setActivationPolicy(.regular)
NSApplication.shared.activate(ignoringOtherApps: true)

PawseApp.main()
