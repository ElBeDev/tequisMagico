//
//  ImageCache.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import UIKit

/// Ancho al que se pide una foto: lo mismo que hace la web con `srcset`, para no bajar el original
/// (las fotos del panel y de Commons pesan hasta 3–4 MB cada una).
nonisolated enum PhotoWidth: Int {
    /// Miniatura de renglón o de pin del mapa.
    case thumb = 384
    /// Tarjeta a lo ancho del celular.
    case card = 828
    /// Foto principal de una ficha o de la portada.
    case hero = 1200
}

/// Arma la URL ligera de una foto, igual que `web/lib/images.ts` y `commonsThumb` de `web/lib/data.ts`:
/// - Fotos del panel (y la copia de Commons, que también vive ahí) y de los hosts que la web optimiza →
///   el optimizador de la web (`/_next/image`), que las entrega en AVIF/WebP al ancho pedido y en caché.
/// - Originales de Wikimedia Commons → su miniatura estándar de 960 o 1280 px.
/// - Lo demás se pide tal cual.
nonisolated enum ImageURL {
    private static let optimizedHosts: Set<String> = ["panel.tequismagico.com", "vuelaenglobo.com", "salavive.mx"]
    private static let optimizer = "https://tequismagico.com/_next/image"

    static func resolve(_ raw: String, width: PhotoWidth) -> URL? {
        guard let url = URL(string: raw), let host = url.host() else { return URL(string: raw) }

        if optimizedHosts.contains(host) {
            var components = URLComponents(string: optimizer)!
            components.queryItems = [
                URLQueryItem(name: "url", value: raw),
                URLQueryItem(name: "w", value: String(width.rawValue)),
                URLQueryItem(name: "q", value: "75"),
            ]
            // URLComponents no escapa ":" ni "/" dentro de un valor; Next sí los acepta así, pero se
            // escapan igual que en la web para que la URL (y su caché) sea idéntica.
            components.percentEncodedQuery = components.queryItems?
                .map { "\($0.name)=\($0.value!.addingPercentEncoding(withAllowedCharacters: .alphanumerics.union(CharacterSet(charactersIn: "-._~")))!)" }
                .joined(separator: "&")
            return components.url
        }

        if host == "upload.wikimedia.org", !url.path().contains("/thumb/") {
            // /wikipedia/commons/a/ab/Archivo.jpg → /wikipedia/commons/thumb/a/ab/Archivo.jpg/960px-Archivo.jpg
            let parts = url.path(percentEncoded: true).split(separator: "/")
            if parts.count == 5, parts[0] == "wikipedia", parts[1] == "commons" {
                let file = parts[4]
                let px = width == .hero ? 1280 : 960
                return URL(string: "https://upload.wikimedia.org/wikipedia/commons/thumb/\(parts[2])/\(parts[3])/\(file)/\(px)px-\(file)")
            }
        }
        return url
    }
}

/// Caché de fotos: en memoria para lo que está en pantalla y en disco (`URLCache`, 300 MB) para que
/// las fotos ya vistas salgan aunque no haya señal, que en los viñedos pasa seguido. También da la
/// `UIImage` real que piden `ShareLink`/`SharePreview` y el índice de Spotlight.
actor ImageCache {
    static let shared = ImageCache()

    private let memory = NSCache<NSString, UIImage>()
    private var inFlight: [String: Task<UIImage?, Never>] = [:]

    private let session: URLSession = {
        let config = URLSessionConfiguration.default
        config.urlCache = URLCache(memoryCapacity: 30 * 1024 * 1024, diskCapacity: 300 * 1024 * 1024)
        config.requestCachePolicy = .returnCacheDataElseLoad
        config.httpAdditionalHeaders = ["Accept": "image/avif,image/webp,image/*;q=0.8"]
        config.timeoutIntervalForRequest = 20
        return URLSession(configuration: config)
    }()

    init() {
        memory.totalCostLimit = 80 * 1024 * 1024
    }

    func cachedImage(for urlString: String, width: PhotoWidth = .card) -> UIImage? {
        memory.object(forKey: Self.key(urlString, width))
    }

    func load(_ urlString: String, width: PhotoWidth = .card) async -> UIImage? {
        let key = Self.key(urlString, width)
        if let cached = memory.object(forKey: key) { return cached }
        if let existing = inFlight[key as String] { return await existing.value }
        guard let url = ImageURL.resolve(urlString, width: width) else { return nil }

        let session = self.session
        let task = Task<UIImage?, Never> {
            guard let (data, response) = try? await session.data(from: url),
                  let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode),
                  let image = UIImage(data: data) else {
                return nil
            }
            // Decodifica fuera del hilo principal para que el scroll no tartamudee.
            return await image.byPreparingForDisplay() ?? image
        }
        inFlight[key as String] = task
        let image = await task.value
        inFlight[key as String] = nil
        if let image {
            memory.setObject(image, forKey: key, cost: Int(image.size.width * image.size.height * image.scale * image.scale * 4))
        }
        return image
    }

    private static func key(_ urlString: String, _ width: PhotoWidth) -> NSString {
        "\(width.rawValue)|\(urlString)" as NSString
    }
}
