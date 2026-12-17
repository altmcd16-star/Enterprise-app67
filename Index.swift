import SwiftUI

@main
struct AppInstallerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @Environment(\.openURL) private var openURL
    
    // Paste your raw GitHub link to manifest.plist here
    @State private var manifestURL: String = "https://githubusercontent.com"
    @State private var statusMessage: String = "Ready to install"
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "arrow.down.circle.fill")
                .font(.system(size: 60))
                .foregroundStyle(.blue)
            
            Text("GitHub OTA Installer")
                .font(.title2)
                .fontWeight(.bold)
            
            TextField("Paste raw manifest.plist URL", text: $manifestURL)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)
                .disableAutocorrection(true)
                .padding(.horizontal)
            
            Button(action: installApp) {
                Text("Download & Install App")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
            
            Text(statusMessage)
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
    
    private func installApp() {
        let cleanURL = manifestURL.trimmingCharacters(in: .whitespacesAndNewlines)
        let fullItmsLink = "itms-services://?action=download-manifest&url=\(cleanURL)"
        
        guard let url = URL(string: fullItmsLink) else {
            statusMessage = "Invalid URL format"
            return
        }
        
        statusMessage = "Opening iOS installer..."
        openURL(url)
    }
}
