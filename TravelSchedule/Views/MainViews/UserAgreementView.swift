//
//  UserAgreementView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 28.12.2026.
//

import SwiftUI
import WebKit

// MARK: - UIViewRepresentable

private struct WebPageView: UIViewRepresentable {

    let url: URL
    let colorScheme: ColorScheme

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()

        webView.isOpaque = false
        setThemeCookie(for: webView, context: context) {
            webView.load(URLRequest(url: url))
        }

        return webView
    }

    func updateUIView(
        _ uiView: WKWebView,
        context: Context
    ) {
        guard context.coordinator.appliedColorScheme != colorScheme else {
            return
        }
        
        uiView.isOpaque = false

        setThemeCookie(for: uiView, context: context) {
            uiView.reload()
        }
    }
    
    // MARK: - Theme Handling

    private func setThemeCookie(
        for webView: WKWebView,
        context: Context,
        completion: @escaping () -> Void
    ) {
        let theme = colorScheme == .dark ? "dark" : "light"

        context.coordinator.appliedColorScheme = colorScheme

        let properties: [HTTPCookiePropertyKey: Any] = [
            .domain: "yandex.ru",
            .path: "/",
            .name: "documentation_theme",
            .value: theme,
            .secure: "TRUE",
        ]

        guard let cookie = HTTPCookie(properties: properties) else {
            completion()
            return
        }

        webView.configuration.websiteDataStore
            .httpCookieStore.setCookie(cookie) {
                DispatchQueue.main.async {
                    completion()
                }
            }
    }
    
    // MARK: - Coordinator

    final class Coordinator {
        var appliedColorScheme: ColorScheme?
    }

}

struct UserAgreementView: View {
    
    // MARK: - Properties
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var colorScheme
    
    // MARK: - View

    var body: some View {
        NavigationStack {
            ZStack {
                Color.ypWhite
                if let url = URL(
                    string: "https://yandex.ru/legal/practicum_offer"
                ) {
                    WebPageView(url: url, colorScheme: colorScheme)
                        .ignoresSafeArea(edges: .bottom)
                }
            }.background(.ypWhite)
                .navigationTitle("Пользовательское соглашение")

                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: SystemIcon.back.rawValue)
                                .foregroundStyle(.ypBlack)
                        }
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    UserAgreementView()
}
