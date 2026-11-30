//
//  RetryableAsyncImage.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import SwiftUI

/// Reemplazo de `AsyncImage` con reintento automático (2 intentos extra con backoff) —
/// una foto que falla por un hipo de red ya no se queda pegada en el placeholder para
/// siempre. Usa `ImageCache` por debajo, así que reaparecer en pantalla no re-descarga.
struct RetryableAsyncImage<Content: View, PlaceholderView: View>: View {
    let urlString: String?
    var width: PhotoWidth = .card
    @ViewBuilder var content: (Image) -> Content
    @ViewBuilder var placeholder: () -> PlaceholderView

    @State private var uiImage: UIImage?

    private let maxRetries = 2

    var body: some View {
        Group {
            if let uiImage {
                content(Image(uiImage: uiImage))
            } else {
                placeholder()
            }
        }
        .task(id: urlString) {
            await loadWithRetries()
        }
    }

    private func loadWithRetries() async {
        guard let urlString, !urlString.isEmpty else {
            uiImage = nil
            return
        }
        if let cached = await ImageCache.shared.cachedImage(for: urlString, width: width) {
            uiImage = cached
            return
        }
        uiImage = nil
        for attempt in 0...maxRetries {
            if Task.isCancelled { return }
            if let image = await ImageCache.shared.load(urlString, width: width) {
                withAnimation(.easeOut(duration: 0.25)) { uiImage = image }
                return
            }
            if attempt < maxRetries {
                try? await Task.sleep(for: .seconds(Double(attempt + 1)))
            }
        }
    }
}

/// Foto de un lugar o evento con el comportamiento de `Photo` de la web (`web/components/Cards.tsx`):
/// recorta para llenar el marco y, si no hay foto, un bloque liso en piedra con el nombre de su tipo.
/// Mientras carga, un paso de tono (`tmSurface`), sin rueditas de carga.
struct TMPhoto: View {
    let url: String?
    var label: String?
    var width: PhotoWidth = .card

    var body: some View {
        Color.tmSurface
            .overlay {
                if let url, !url.isEmpty {
                    RetryableAsyncImage(urlString: url, width: width) { image in
                        image.resizable().scaledToFill()
                    } placeholder: {
                        Color.tmSurface
                    }
                } else {
                    ZStack(alignment: .bottomLeading) {
                        Color.tmStone
                        if let label {
                            Text(label)
                                .font(TMFont.serif(.lead))
                                .foregroundStyle(.white)
                                .padding(16)
                        }
                    }
                }
            }
            .clipped()
            .accessibilityHidden(true)
    }
}
