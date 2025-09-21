// MainTabView.swift

import SwiftUI

struct MainTabView: View {
    
    // We still observe the manager, as it's our source of truth.
    @StateObject private var deepLinkManager = DeepLinkManager.shared
    
    // ❌ REMOVED: We no longer need a separate local state for the selected tab.
    // @State private var selectedTab: DeepLinkManager.Page = .home
    
    var body: some View {
        // ✅ CHANGED: We bind the TabView's selection DIRECTLY to the deep link manager.
        TabView(selection: $deepLinkManager.currentView) {
            
            // 1. Home Page Tab
            HomePage()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(DeepLinkManager.Page.home)
            
            // 2. SDK Events Page Tab
            SDKEventsPage()
                .tabItem {
                    Label("SDK Events", systemImage: "memorychip.fill")
                }
                .tag(DeepLinkManager.Page.sdkEvents)

            // 3. S2S Events Page Tab
            S2SEventsPage()
                .tabItem {
                    Label("S2S Events", systemImage: "server.rack")
                }
                .tag(DeepLinkManager.Page.s2sEvents)
            
            // 4. Links Generator Page Tab
            LinksGeneratorPage()
                .tabItem {
                    Label("Generate", systemImage: "link.badge.plus")
                }
                .tag(DeepLinkManager.Page.linksGenerator)
        }
        .tint(.accentColor)
        
        // ❌ REMOVED: These modifiers are no longer necessary because of the direct binding.
        // The UI will now update automatically whenever deepLinkManager.currentView changes.
        // .onChange(of: deepLinkManager.currentView) { ... }
        // .onAppear { ... }
    }
}
