//
//  Place.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import Foundation
import SwiftData
import CoreLocation

/// Un lugar de Tequisquiapan, tal como lo da `GET /api/places` (el mismo que lee la web).
@Model
final class Place {
    // MARK: - Identificación
    var id: UUID
    var name: String
    var category: PlaceCategory
    var subcategory: String
    /// El mismo slug que la web (`/lugar/<slug>`), derivado del nombre en `SyncService`.
    var slug: String = ""

    // MARK: - Ubicación
    var latitude: Double
    var longitude: Double
    var address: String

    // MARK: - Información Básica
    var shortDescription: String
    var fullDescription: String
    var priceRange: PriceRange

    // MARK: - Medios
    var imageURLs: [String]
    var videoURLs: [String]
    var thumbnailURL: String?

    // MARK: - Contacto
    var phoneNumber: String?
    var email: String?
    var website: String?
    var whatsappNumber: String?
    /// Cuentas oficiales del negocio (columnas `instagram_url` / `facebook_url`).
    var instagramURL: String?
    var facebookURL: String?

    // MARK: - Horarios (JSON String)
    var scheduleJSON: String? // {"lunes": "9:00-18:00", "martes": "9:00-18:00", ...}

    // MARK: - Características
    var amenities: [String]
    var tags: [String]

    // MARK: - Rating y Reviews
    // Vienen de la carga inicial, no son reseñas reales: la app y la web no los muestran.
    var rating: Double
    var reviewsCount: Int

    // MARK: - Business Info
    var businessTier: BusinessTier
    var businessOwnerID: String?
    var isActive: Bool
    var isFeatured: Bool
    /// Insignia "Verificado" que ve el usuario.
    var isVerified: Bool
    /// ¿Teléfono, web y horario confirmados contra una fuente? Distinto de `isVerified`: si es falso,
    /// la ficha avisa "llama antes de ir", igual que la web.
    var contentVerified: Bool = false
    /// Plataformas de reserva (booking, airbnb…). Con valor por defecto para que SwiftData migre solo.
    var bookingPlatforms: [String] = []

    // MARK: - Metadata
    var createdAt: Date
    var updatedAt: Date
    var viewsCount: Int
    var favoritesCount: Int

    // MARK: - Estado local del usuario (no viene del API)
    /// Guardado en "Mi viaje". Solo en el teléfono, nunca se manda a ningún lado.
    var isFavorite: Bool = false
    /// Cuándo se guardó: "Mi viaje" los muestra (y arma la ruta) en ese orden, como la web.
    var savedAt: Date?

    init(
        id: UUID = UUID(),
        name: String,
        category: PlaceCategory,
        subcategory: String,
        latitude: Double,
        longitude: Double,
        address: String,
        shortDescription: String,
        fullDescription: String,
        priceRange: PriceRange = .moderate,
        imageURLs: [String] = [],
        videoURLs: [String] = [],
        thumbnailURL: String? = nil,
        phoneNumber: String? = nil,
        email: String? = nil,
        website: String? = nil,
        whatsappNumber: String? = nil,
        instagramURL: String? = nil,
        facebookURL: String? = nil,
        scheduleJSON: String? = nil,
        amenities: [String] = [],
        tags: [String] = [],
        rating: Double = 0.0,
        reviewsCount: Int = 0,
        businessTier: BusinessTier = .none,
        businessOwnerID: String? = nil,
        isActive: Bool = true,
        isFeatured: Bool = false,
        isVerified: Bool = false,
        contentVerified: Bool = false,
        bookingPlatforms: [String] = [],
        createdAt: Date = Date(),
        updatedAt: Date = Date(),
        viewsCount: Int = 0,
        favoritesCount: Int = 0
    ) {
        self.id = id
        self.name = name
        self.category = category
        self.subcategory = subcategory
        self.latitude = latitude
        self.longitude = longitude
        self.address = address
        self.shortDescription = shortDescription
        self.fullDescription = fullDescription
        self.priceRange = priceRange
        self.imageURLs = imageURLs
        self.videoURLs = videoURLs
        self.thumbnailURL = thumbnailURL
        self.phoneNumber = phoneNumber
        self.email = email
        self.website = website
        self.whatsappNumber = whatsappNumber
        self.instagramURL = instagramURL
        self.facebookURL = facebookURL
        self.scheduleJSON = scheduleJSON
        self.amenities = amenities
        self.tags = tags
        self.rating = rating
        self.reviewsCount = reviewsCount
        self.businessTier = businessTier
        self.businessOwnerID = businessOwnerID
        self.isActive = isActive
        self.isFeatured = isFeatured
        self.isVerified = isVerified
        self.bookingPlatforms = bookingPlatforms
        self.contentVerified = contentVerified
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.viewsCount = viewsCount
        self.favoritesCount = favoritesCount
    }

    // MARK: - Computed Properties
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    /// Fotos de la galería; si no hay, la miniatura.
    var photos: [String] {
        if !imageURLs.isEmpty { return imageURLs }
        return thumbnailURL.map { [$0] } ?? []
    }

    /// Amenidades y etiquetas en español, tal cual del API (`featureKeys` de la web).
    var featureKeys: [String] { amenities + tags }

    /// La ficha en la web, para compartir: quien la recibe la abre aunque no tenga la app.
    var webURL: URL {
        URL(string: "https://tequismagico.com/lugar/\(slug.isEmpty ? Slug.make(name) : slug)")!
    }

    /// "$$ · Moderado", como en la ficha de la web.
    var priceText: String {
        priceRange.rawValue == priceRange.description ? priceRange.rawValue : "\(priceRange.rawValue) · \(priceRange.description)"
    }

    /// Municipio según la dirección (`localityOf` de la web): varios viñedos están en municipios vecinos.
    var locality: String {
        let last = Slug.fold(address.split(separator: ",").last.map { $0.trimmingCharacters(in: .whitespaces) } ?? "")
        return Place.nearbyTowns.first { Slug.fold($0) == last } ?? "Tequisquiapan"
    }

    /// La dirección con municipio y estado si no los trae (`fullAddress` de la web).
    var fullAddress: String {
        if locality != "Tequisquiapan" { return "\(address), Qro." }
        return address.localizedCaseInsensitiveContains("tequisquiapan") ? address : "\(address), Tequisquiapan, Qro."
    }

    private static let nearbyTowns = ["Ezequiel Montes", "Colón", "Cadereyta de Montes", "San Juan del Río", "Pedro Escobedo"]

    /// Horario por día en orden, para mostrarlo.
    var schedule: [String: String]? {
        guard let json = scheduleJSON, let data = json.data(using: .utf8),
              let dict = try? JSONDecoder().decode([String: String].self, from: data), !dict.isEmpty else { return nil }
        return dict
    }
}

// MARK: - Slugs (los mismos que `slugify` y `assignSlugs` de web/lib/data.ts)

nonisolated enum Slug {
    /// Sin acentos y en minúsculas, para comparar búsquedas (`foldText` de la web).
    static func fold(_ text: String) -> String {
        text.folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "es_MX"))
    }

    static func make(_ text: String) -> String {
        let decomposed = text.decomposedStringWithCanonicalMapping.unicodeScalars
            .filter { !(0x300...0x36F).contains($0.value) }
        let lower = String(String.UnicodeScalarView(decomposed)).lowercased()
        var out = ""
        var pendingDash = false
        for scalar in lower.unicodeScalars {
            if ("a"..."z").contains(Character(scalar)) || ("0"..."9").contains(Character(scalar)) {
                if pendingDash && !out.isEmpty { out.append("-") }
                pendingDash = false
                out.unicodeScalars.append(scalar)
            } else {
                pendingDash = true
            }
        }
        return out
    }

    /// Asigna slugs en el mismo orden que la web (por id): si dos nombres coinciden, el segundo lleva
    /// el inicio de su id, así la liga compartida es la misma página que en tequismagico.com.
    static func assign<T>(_ items: [T], id: (T) -> UUID, base: (T) -> String, set: (T, String) -> Void) {
        var seen = Set<String>()
        let sorted = items.sorted { id($0).uuidString.lowercased() < id($1).uuidString.lowercased() }
        for item in sorted {
            let lowerID = id(item).uuidString.lowercased()
            var slug = make(base(item))
            if slug.isEmpty { slug = String(lowerID.prefix(8)) }
            if seen.contains(slug) { slug = "\(slug)-\(lowerID.prefix(6))" }
            seen.insert(slug)
            set(item, slug)
        }
    }
}

// MARK: - Sincronización con el API
extension Place {
    convenience init(dto: PlaceDTO) {
        self.init(
            id: dto.id,
            name: dto.name,
            category: PlaceCategory(dbValue: dto.category) ?? .turistico,
            subcategory: dto.subcategory,
            latitude: dto.latitude,
            longitude: dto.longitude,
            address: dto.address,
            shortDescription: dto.shortDescription,
            fullDescription: dto.fullDescription,
            priceRange: PriceRange(dbValue: dto.priceRange) ?? .moderate,
            imageURLs: dto.imageURLs,
            videoURLs: dto.videoURLs,
            thumbnailURL: dto.thumbnailURL,
            phoneNumber: dto.phoneNumber,
            email: dto.email,
            website: dto.website,
            whatsappNumber: dto.whatsappNumber,
            instagramURL: dto.instagramURL,
            facebookURL: dto.facebookURL,
            scheduleJSON: dto.scheduleJSON,
            amenities: dto.amenities,
            tags: dto.tags,
            rating: dto.rating,
            reviewsCount: dto.reviewsCount,
            businessTier: BusinessTier(dbValue: dto.businessTier) ?? .none,
            isFeatured: dto.isFeatured,
            isVerified: dto.isVerified,
            contentVerified: dto.contentVerified,
            bookingPlatforms: dto.bookingPlatforms,
            viewsCount: dto.viewsCount,
            favoritesCount: dto.favoritesCount
        )
    }

    /// Actualiza este lugar ya guardado con los datos frescos del API (conserva el `id` y el favorito).
    func apply(_ dto: PlaceDTO) {
        name = dto.name
        category = PlaceCategory(dbValue: dto.category) ?? category
        subcategory = dto.subcategory
        latitude = dto.latitude
        longitude = dto.longitude
        address = dto.address
        shortDescription = dto.shortDescription
        fullDescription = dto.fullDescription
        priceRange = PriceRange(dbValue: dto.priceRange) ?? priceRange
        imageURLs = dto.imageURLs
        videoURLs = dto.videoURLs
        thumbnailURL = dto.thumbnailURL
        phoneNumber = dto.phoneNumber
        email = dto.email
        website = dto.website
        whatsappNumber = dto.whatsappNumber
        instagramURL = dto.instagramURL
        facebookURL = dto.facebookURL
        scheduleJSON = dto.scheduleJSON
        amenities = dto.amenities
        tags = dto.tags
        rating = dto.rating
        reviewsCount = dto.reviewsCount
        businessTier = BusinessTier(dbValue: dto.businessTier) ?? businessTier
        isActive = true
        isFeatured = dto.isFeatured
        isVerified = dto.isVerified
        contentVerified = dto.contentVerified
        bookingPlatforms = dto.bookingPlatforms
        viewsCount = dto.viewsCount
        favoritesCount = dto.favoritesCount
        updatedAt = Date()
    }
}

// MARK: - Sample Data (solo para las vistas previas de Xcode)
extension Place {
    static var sample: Place {
        Place(
            name: "Plaza Miguel Hidalgo",
            category: .turistico,
            subcategory: "Plaza",
            latitude: 20.5213,
            longitude: -99.8936,
            address: "Centro, 76750 Tequisquiapan, Qro.",
            shortDescription: "Corazón del pueblo mágico",
            fullDescription: "La plaza principal de Tequisquiapan, rodeada de portales y árboles centenarios.",
            priceRange: .free,
            amenities: ["Bancas", "Iluminación"],
            tags: ["Histórico", "Familiar"],
            contentVerified: true
        )
    }
}
