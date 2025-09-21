// SunnyIOSApp.swift

import SwiftUI

@main
struct SunnyIOSApp: App {

    // This line connects your AppDelegate to the SwiftUI app lifecycle.
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
