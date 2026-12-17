import SwiftUI

@main
struct LinkLauncherApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @Environment(\.openURL) private var openURL
    
    // Paste any itms-services:// link here
    @State private var linkText: String = "itms-services://?action=download-manifest&url="
    @State private var statusMessage: String = "Ready"
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "link.circle.fill")
                .font(.system(size: 60))
                .foregroundStyle(.blue)
            
            Text("iOS Link Launcher")
                .font(.title2)
                .fontWeight(.bold)
            
            TextField("Enter itms-services:// link", text: $linkText)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)
                .disableAutocorrection(true)
            
            Button(action: launchLink) {
                Text("Open Link")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            
            Text(statusMessage)
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
    
    private func launchLink() {
        let cleanLink = linkText.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard let url = URL(string: cleanLink) else {
            statusMessage = "Invalid link format"
            return
        }
        
        statusMessage = "Opening link..."
        openURL(url)
    }
}
