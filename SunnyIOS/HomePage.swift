// HomePage.swift

import SwiftUI

struct HomePage: View {
    
    // This view still observes the manager to display the data
    @StateObject private var deepLinkManager = DeepLinkManager.shared
    
    var body: some View {
        VStack {
            HStack {
                Image(systemName: "house.fill")
                    .font(.largeTitle)
                    .foregroundColor(.accentColor)
                Text("Home Page")
                    .font(.largeTitle)
                    .fontWeight(.bold)
            }
            .padding()
            
            Text("Branch Link Data:")
                .font(.headline)
            
            Divider()

            if deepLinkManager.linkData.isEmpty {
                Spacer()
                Text("No deep link data yet.")
                    .foregroundColor(.gray)
                Spacer()
            } else {
                List {
                    ForEach(deepLinkManager.linkData.keys.sorted(), id: \.self) { key in
                        HStack {
                            Text(key)
                                .fontWeight(.bold)
                            Spacer()
                            Text(String(describing: deepLinkManager.linkData[key]!))
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.trailing)
                        }
                    }
                }
            }
        }
    }
}
