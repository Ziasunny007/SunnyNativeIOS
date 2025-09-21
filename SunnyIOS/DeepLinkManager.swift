// DeepLinkManager.swift

import Foundation

class DeepLinkManager: ObservableObject {
    
    // Enum to represent the pages/tabs in our app for clean routing
    enum Page {
        case home
        case events
        case sdkEvents      // New page
        case s2sEvents      // New page
        case linksGenerator // New page
    }
    
    static let shared = DeepLinkManager()
    
    // This property will be observed by MainTabView to set the initial tab
    @Published var currentView: Page = .home
    
    // We add a property observer to automatically parse the link when it's updated
    @Published var linkData: [String: Any] = [:] {
        didSet {
            parseDeepLinkForRouting()
        }
    }
    
    private func parseDeepLinkForRouting() {
        // Check for the '$deeplink_path' key provided by Branch
        guard let deeplinkPath = linkData["$deeplink_path"] as? String else {
            // If the key doesn't exist, we stay on the home page (or default tab)
            print("➡️ No deeplink path found, defaulting to Home Page tab")
            currentView = .home
            return
        }
        
        // --- Routing Logic ---
        switch deeplinkPath {
        case "EventsPage":
            print("🚀 Navigating to Events Page tab")
            currentView = .events
        case "SDKEventsPage": // Handle new SDK Events page
            print("🚀 Navigating to SDK Events Page tab")
            currentView = .sdkEvents
        case "S2SEventsPage": // Handle new S2S Events page
            print("🚀 Navigating to S2S Events Page tab")
            currentView = .s2sEvents
        case "LinksGeneratorPage": // Handle new Links Generator page
            print("🚀 Navigating to Links Generator Page tab")
            currentView = .linksGenerator
        default:
            // Handle any other unrecognized paths or default to home
            print("➡️ Path '\(deeplinkPath)' not recognized, defaulting to Home tab")
            currentView = .home
        }
    }
}
