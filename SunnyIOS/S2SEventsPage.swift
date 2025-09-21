// S2SEventsPage.swift

import SwiftUI

struct S2SEventsPage: View {
    var body: some View {
        NavigationView {
            VStack {
                Image(systemName: "server.rack")
                    .font(.system(size: 60))
                    .foregroundColor(.green)
                    .padding(.bottom, 10)
                
                Text("S2S Events Page")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.bottom, 5)
                
                Text("Server-to-server events displayed here.")
                    .font(.headline)
                    .foregroundColor(.gray)
            }
            .navigationTitle("S2S Events")
        }
    }
}
