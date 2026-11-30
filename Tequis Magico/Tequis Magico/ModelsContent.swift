//
//  ModelsContent.swift
//  Tequis Magico
//
//  Contenido editorial que la app toma de la web (`GET https://tequismagico.com/api/app`, armado en
//  web/app/api/app/route.ts): portada, guías, rutas temáticas y créditos de fotos. Así el texto vive
//  en un solo lugar (web/lib/guides.ts, web/lib/home.ts) y no se duplica en Swift.
//

import Foundation
import Observation

struct AppContent: Codable {
    var version: Int
    var home: HomeContent
    var guides: [Guide]
    var routes: [RouteDef]
    var credits: [PhotoCredit]
}

struct ContentPhoto: Codable, Hashable {
    var url: String
    var title: String
    var author: String
    var license: String
    var page: String
}

struct HomeContent: Codable {
    struct Slide: Codable, Hashable {
        var photo: ContentPhoto?
        var alt: String
        var promise: String
    }

    struct Activity: Codable, Hashable {
        var title: String
        var detail: String
        var cta: String
        var subcategory: String
        var photo: ContentPhoto?
    }

    struct Door: Codable, Hashable {
        var label: String
        var categories: [String]
        var photo: ContentPhoto?
    }

    var title: String
    var lead: String
    var promisePrefix: String
    var slides: [Slide]
    var thingsToDo: String
    var activities: [Activity]
    var doors: [Door]
    var whyTitle: String
    var whyText: String
}

struct Guide: Codable, Hashable, Identifiable {
    struct Section: Codable, Hashable, Identifiable {
        var id: String
        var title: String
        var paragraphs: [String]
        var places: [String]
        var tip: String?
        var photo: ContentPhoto?
        var photoAlt: String?
    }

    struct Source: Codable, Hashable {
        var label: String
        var url: String
    }

    var slug: String
    var title: String
    var heroTitle: String
    var lead: String
    var subtitle: String
    var updated: String
    var photo: ContentPhoto?
    var photoAlt: String
    var intro: [String]
    var sections: [Section]
    var sources: [Source]

    var id: String { slug }
    var webURL: URL { URL(string: "https://tequismagico.com/guias/\(slug)")! }
}

struct RouteDef: Codable, Hashable, Identifiable {
    var slug: String
    var title: String
    var subtitle: String
    var subcategories: [String]

    var id: String { slug }
    var webURL: URL { URL(string: "https://tequismagico.com/rutas/\(slug)")! }

    // Plaza Miguel Hidalgo: de aquí sale cada ruta (`ROUTE_START` de la web).
    private static let start = (latitude: 20.5225, longitude: -99.8916)

    /// Las paradas como recorrido: empieza en la plaza y va siempre a la más cercana que falte, igual que
    /// `placesForRoute` de la web (antes la app las ordenaba por rating, que no es real).
    func stops(in places: [Place]) -> [Place] {
        var left = places.filter { $0.isActive && subcategories.contains($0.subcategory) }
        func dist(_ a: (latitude: Double, longitude: Double), _ b: Place) -> Double {
            let dLat = a.latitude - b.latitude
            let dLng = (a.longitude - b.longitude) * cos(a.latitude * .pi / 180)
            return dLat * dLat + dLng * dLng
        }
        var ordered: [Place] = []
        var at = Self.start
        while !left.isEmpty {
            var best = 0
            for i in 1..<left.count where dist(at, left[i]) < dist(at, left[best]) { best = i }
            let next = left.remove(at: best)
            at = (next.latitude, next.longitude)
            ordered.append(next)
        }
        return ordered
    }
}

struct PhotoCredit: Codable, Hashable, Identifiable {
    var title: String
    var author: String
    var license: String
    var licenseUrl: String
    var page: String

    var id: String { page }
}

/// Guarda el contenido de la web: primero la copia que viaja en la app (`Seed/seed-content.json`) o la
/// última que se bajó, y luego lo pide a la web. Si no hay red se queda con lo que tenía.
@Observable
@MainActor
final class ContentStore {
    private(set) var content: AppContent?

    static let remoteURL = URL(string: "https://tequismagico.com/api/app")!

    private static var cacheURL: URL {
        URL.applicationSupportDirectory.appending(path: "app-content.json")
    }

    init() {
        content = Self.loadCached() ?? Self.loadBundled()
    }

    var home: HomeContent? { content?.home }
    var guides: [Guide] { content?.guides ?? [] }
    var routes: [RouteDef] { content?.routes ?? [] }
    var credits: [PhotoCredit] { content?.credits ?? [] }

    func refresh() async {
        guard let data = try? await PlaceAPIService.get(Self.remoteURL),
              let fresh = try? JSONDecoder().decode(AppContent.self, from: data),
              !fresh.guides.isEmpty else { return }
        content = fresh
        try? FileManager.default.createDirectory(at: URL.applicationSupportDirectory, withIntermediateDirectories: true)
        try? data.write(to: Self.cacheURL, options: .atomic)
    }

    private static func loadCached() -> AppContent? {
        guard let data = try? Data(contentsOf: cacheURL) else { return nil }
        return try? JSONDecoder().decode(AppContent.self, from: data)
    }

    private static func loadBundled() -> AppContent? {
        guard let url = Bundle.main.url(forResource: "seed-content", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return nil }
        return try? JSONDecoder().decode(AppContent.self, from: data)
    }
}
