// LinksGeneratorPage.swift

import SwiftUI
import BranchSDK // 👈 Make sure to import the Branch SDK

// A helper struct to manage our dynamic list of key-value pairs
struct KeyValuePair: Identifiable, Hashable {
    let id = UUID()
    var key: String = ""
    var value: String = ""
}

struct LinksGeneratorPage: View {
    
    // MARK: - State Variables
    
    // Holds the custom alias for the link
    @State private var alias: String = ""
    
    // An array to hold the custom key-value data pairs
    @State private var keyValuePairs: [KeyValuePair] = [KeyValuePair(key: "", value: "")]
    
    // Stores the final generated link to display to the user
    @State private var generatedLink: String? = nil
    
    // Shows an alert if link generation fails
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    // Shows a progress view while the link is being created
    @State private var isGenerating = false

    // MARK: - Body
    
    var body: some View {
        NavigationView {
            Form {
                // SECTION 1: Link Properties (Alias)
                Section(header: Text("Link Properties")) {
                    TextField("Link Alias (optional)", text: $alias)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                }
                
                // SECTION 2: Custom Link Data
                Section(header: Text("Custom Link Data")) {
                    // Loop through our array of key-value pairs
                    ForEach($keyValuePairs) { $pair in
                        HStack {
                            TextField("Key", text: $pair.key)
                                .autocapitalization(.none)
                                .disableAutocorrection(true)
                            
                            Divider()
                            
                            TextField("Value", text: $pair.value)
                                .disableAutocorrection(true)
                            
                            // Button to remove a key-value pair
                            Button(action: {
                                removePair(item: pair)
                            }) {
                                Image(systemName: "minus.circle.fill")
                                    .foregroundColor(.red)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    
                    // Button to add a new key-value pair
                    Button(action: addPair) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                            Text("Add Parameter")
                        }
                    }
                }
                
                // SECTION 3: Generate Button
                Section {
                    Button(action: generateLink) {
                        HStack {
                            Spacer()
                            if isGenerating {
                                ProgressView()
                                    .padding(.trailing, 5)
                                Text("Generating...")
                            } else {
                                Image(systemName: "link")
                                Text("Generate Link")
                            }
                            Spacer()
                        }
                    }
                    .disabled(isGenerating)
                }
                
                // SECTION 4: Display the Result
                if let link = generatedLink {
                    Section(header: Text("Your Generated Link")) {
                        HStack {
                            Text(link)
                                .foregroundColor(.accentColor)
                                .lineLimit(1)
                                .truncationMode(.middle)
                            
                            Spacer()
                            
                            Button(action: {
                                UIPasteboard.general.string = link
                            }) {
                                Image(systemName: "doc.on.doc.fill")
                            }
                        }
                    }
                }
            }
            .navigationTitle("Link Generator")
            .alert(isPresented: $showingAlert) {
                Alert(title: Text("Error"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
            }
        }
    }
    
    // MARK: - Logic Functions
    
    /// Adds a new empty KeyValuePair to the list.
    private func addPair() {
        keyValuePairs.append(KeyValuePair())
    }
    
    /// Removes a specific KeyValuePair from the list.
    private func removePair(item: KeyValuePair) {
        // We ensure there's always at least one row
        if keyValuePairs.count > 1 {
            keyValuePairs.removeAll { $0.id == item.id }
        }
    }
    
    /// The main function to generate the Branch deep link.
    private func generateLink() {
        self.isGenerating = true
        self.generatedLink = nil // Clear previous link
        
        // 1. Create the Branch Universal Object (BUO)
        let buo = BranchUniversalObject(canonicalIdentifier: "content/\(UUID().uuidString)")
        buo.title = "Generated In-App"
        buo.contentDescription = "This link was generated by the SunnyIOS app."
        
        // Convert our UI key-value pairs into a Swift dictionary
        let customData = keyValuePairs.reduce(into: [String: String]()) { dict, pair in
            if !pair.key.isEmpty {
                dict[pair.key] = pair.value
            }
        }
        
        // Convert the Swift Dictionary to an NSMutableDictionary before assigning it.
        buo.contentMetadata.customMetadata = NSMutableDictionary(dictionary: customData)
        
        // 2. Create the Branch Link Properties
        let lp = BranchLinkProperties()
        lp.channel = "in-app-generator"
        lp.feature = "link_creation"
        
        if !alias.trimmingCharacters(in: .whitespaces).isEmpty {
            lp.alias = alias
        }
        
        // 3. Get the short URL
        buo.getShortUrl(with: lp) { url, error in
            DispatchQueue.main.async {
                self.isGenerating = false
                
                if let error = error {
                    print("Branch link generation error: \(error.localizedDescription)")
                    self.alertMessage = error.localizedDescription
                    self.showingAlert = true
                } else if let url = url {
                    print("Successfully generated Branch link: \(url)")
                    self.generatedLink = url
                } else {
                    self.alertMessage = "An unknown error occurred."
                    self.showingAlert = true
                }
            }
        }
    }
}
