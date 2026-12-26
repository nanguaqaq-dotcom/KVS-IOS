import SwiftUI
import WebKit

@main struct Apex: App {
    var body: some Scene {
        WindowGroup { Replay().preferredColorScheme(.dark) }
    }
}
struct Replay: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let web = WKWebView()
        web.scrollView.bounces = false
        web.scrollView.contentInsetAdjustmentBehavior = .never
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            web.loadFileURL(url, allowingReadAccessTo: url)
        }
        return web
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
