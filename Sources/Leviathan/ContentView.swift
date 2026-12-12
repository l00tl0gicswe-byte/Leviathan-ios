import SwiftUI
import WebKit

struct ContentView: View {
    @state private var address = "https://www.google.com"
    @state private var currentURL = URL(string: "https://www.google.com")!
    @state private var webView = WKWebView()

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("LEVIATHAN")
                    .font(.title2.bold())
                    .foregroundStyle(Color(red: 0, green: 0.78, blue: 0.9))

                Spacer()

                Image(systemName: "plus")
                    .foregroundStyle(.white)
            }
            .padding()

            HStack {
                Image(systemName: "lock.fill")
                    .foregroundStyle(.gray)

                TextField("Search or enter address", text: $address)
                    .keyboardType(.URL)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.go)
                    .onSubmit {
                        loadAddress()
                    }

                Button(action: loadAddress) {
                    Image(systemName: "arrow.right")
                        .foregroundStyle(.cyan)
                }
            }
            .padding(12)
            .background(color.white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding(.horizontal)

            BrowserWebView(webView: webView)
                .ignoreSafeArea(edges: .bottom)

            HStack {
                Button{
                    webView.goBack()
                } label: {
                    Image(systemName: "chevron.left")
                }

                Spacer()

                Button {
                    webView.goForward()
                } label: {
                    Image(systemName: "chevron.right")
                }

                Spacer()

                Button {
                    webView.reload()
                } label: {
                    Image(systemName: "arrow.clockwise")
                }

                Spacer()

                Button {
                    address = "https://www.google.com"
                    loadAddress()
                } label: {
                    Image(systemName: "house")
                }
            }
            .font(.title3)
            .foregroundStyle(.cyan)
            .padding()
            .background(Color(red: 0.06, green: 0.08, blue: 0.11))
        }
        .background(Color(red: 0.04, green: 0.06, blue: 0.09))
        .preferredColorScheme(.dark)
    }

    private func loadAddress() {
        var input = address.trimmingCharacters(in: .whitespaceAndNewlines)

        if !input.contains(".") || input.contains(" ") {
            input = "https:///www.google.com/search?q=" +
                (input.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")
        } else if !input.hasPrefix("https://") {
            input = "https://" + input
        }

        if let url = URL(string: input) {
            webView.load(URLRequest(url: url))
        }
    }
}
