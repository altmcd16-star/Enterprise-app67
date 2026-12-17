    private func installApp() {
        let cleanIPAURL = manifestURL.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !cleanIPAURL.isEmpty else {
            statusMessage = "Please enter an IPA URL"
            return
        }
        
        // 1. Build the plist XML with the proper Apple DTD
        let plistXML = """
        <?xml version="1.0" encoding="UTF-8"?>
        <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://apple.com">
        <plist version="1.0">
        <dict>
            <key>items</key>
            <array>
                <dict>
                    <key>assets</key>
                    <array>
                        <dict>
                            <key>kind</key>
                            <string>software-package</string>
                            <key>url</key>
                            <string>\(cleanIPAURL)</string>
                        </dict>
                    </array>
                    <key>metadata</key>
                    <dict>
                        <key>bundle-identifier</key>
                        <string>com.app.installer</string>
                        <key>bundle-version</key>
                        <string>1.0</string>
                        <key>kind</key>
                        <string>software</string>
                        <key>title</key>
                        <string>Custom App</string>
                    </dict>
                </dict>
            </array>
        </dict>
        </plist>
        """
        
        // 2. Encode the XML and escape Base64 characters (+, /, =) for the URL query
        guard let plistData = plistXML.data(using: .utf8) else {
            statusMessage = "Failed to encode manifest"
            return
        }
        
        let base64Plist = plistData.base64EncodedString()
        let dataURI = "data:application/xml;base64,\(base64Plist)"
        
        var allowed = CharacterSet.urlQueryAllowed
        allowed.remove(charactersIn: "+/=&?")
        
        guard let encodedDataURI = dataURI.addingPercentEncoding(withAllowedCharacters: allowed),
              let url = URL(string: "itms-services://?action=download-manifest&url=\(encodedDataURI)") else {
            statusMessage = "Invalid IPA URL"
            return
        }
        
        statusMessage = "Opening iOS installer..."
        openURL(url)
    }
