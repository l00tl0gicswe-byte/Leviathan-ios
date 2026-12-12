import SwiftUI
import WebKit

struct ContentView: View {
    @State private var address = "https://www.google.com"
    @State private var webView = WKWebView()

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 8) {
                TextField("Sök eller ange adress", text: $address)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.URL)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .onSubmit {
                        loadAddress()
                    }

                Button("Gå") {
                    loadAddress()
                }
                .foregroundColor(.white)
            }
            .padding()
            .background(Color(red: 0.07, green: 0.08, blue: 0.10))

            BrowserWebView(webView: webView)
        }
        .background(Color(red: 0.07, green: 0.08, blue: 0.10))
        .onAppear {
            webView.load(URLRequest(url: URL(string: address)!))
        }
    }

    private func loadAddress() {
        var input = address.trimmingCharacters(
            in: CharacterSet.whitespacesAndNewlines
        )

        if !input.contains(".") || input.contains(" ") {
            let query = input.addingPercentEncoding(
                withAllowedCharacters: CharacterSet.urlQueryAllowed
            ) ?? ""
            input = "https://www.google.com/search?q=\(query)"
        } else if !input.hasPrefix("http://") &&
                    !input.hasPrefix("https://") {
            input = "https://" + input
        }

        guard let url = URL(string: input) else { return }
        address = input
        webView.load(URLRequest(url: url))
    }
}

struct BrowserWebView: UIViewRepresentable {
    let webView: WKWebView

    func makeUIView(context: Context) -> WKWebView {
        webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
