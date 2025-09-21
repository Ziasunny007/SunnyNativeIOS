// EventsPage.swift

import SwiftUI

struct EventsPage: View {
    var body: some View {
        VStack {
            Image(systemName: "calendar")
                .font(.system(size: 60))
                .foregroundColor(.orange)
            
            Text("Events Page")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding()
            
            Text("You were deep linked here!")
                .font(.headline)
                .foregroundColor(.gray)
        }
    }
}
