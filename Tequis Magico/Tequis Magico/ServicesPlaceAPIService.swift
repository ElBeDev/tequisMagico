//
//  PlaceAPIService.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import Foundation

/// Representa una fila de `places` tal como la devuelve `GET /api/places` del panel.
struct PlaceDTO: Decodable {
    let id: UUID
    let name: String
    let category: String
    let subcategory: String
    let latitude: Double
    let longitude: Double
    let address: String
    let shortDescription: String
    let fullDescription: String
    let priceRange: String
    let imageURLs: [String]
    let videoURLs: [String]
    let thumbnailURL: String?
    let phoneNumber: String?
    let email: String?
    let website: String?
    let whatsappNumber: String?
    let instagramURL: String?
    let facebookURL: String?
    let contentVerified: Bool
    let amenities: [String]
    let tags: [String]
    let rating: Double
    let reviewsCount: Int
    let businessTier: String
    let isFeatured: Bool
    let isVerified: Bool
    let viewsCount: Int
    let favoritesCount: Int
    /// JSON crudo tal como lo captura el panel, ej. {"lunes":"9:00-18:00",...}.
    let scheduleJSON: String?
    /// Plataformas de reserva del lugar (Booking, Airbnb…), sin URL: el botón va a
    /// tequismagico.com/go/<id>/<plataforma>, que la resuelve y mide el clic.
    let bookingPlatforms: [String]

    private struct BookingLinkDTO: Decodable { let platform: String }

    private enum CodingKeys: String, CodingKey {
        case id, name, category, subcategory, latitude, longitude, address
        case shortDescription = "short_description"
        case fullDescription = "full_description"
        case priceRange = "price_range"
        case imageURLs = "image_urls"
        case videoURLs = "video_urls"
        case thumbnailURL = "thumbnail_url"
        case phoneNumber = "phone_number"
        case email, website
        case whatsappNumber = "whatsapp_number"
        case instagramURL = "instagram_url"
        case facebookURL = "facebook_url"
        case contentVerified = "content_verified"
        case amenities, tags, rating
        case reviewsCount = "reviews_count"
        case businessTier = "business_tier"
        case isFeatured = "is_featured"
        case isVerified = "is_verified"
        case viewsCount = "views_count"
        case favoritesCount = "favorites_count"
        case scheduleJSON = "schedule_json"
        case bookingLinks = "booking_links"
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(UUID.self, forKey: .id)
        name = try c.decode(String.self, forKey: .name)
        category = try c.decode(String.self, forKey: .category)
        subcategory = try c.decodeIfPresent(String.self, forKey: .subcategory) ?? ""
        // Postgres NUMERIC/DECIMAL llega como string desde Neon, no como número JSON.
        latitude = try Self.decodeFlexibleDouble(c, .latitude)
        longitude = try Self.decodeFlexibleDouble(c, .longitude)
        address = try c.decode(String.self, forKey: .address)
        shortDescription = try c.decode(String.self, forKey: .shortDescription)
        fullDescription = try c.decode(String.self, forKey: .fullDescription)
        priceRange = try c.decode(String.self, forKey: .priceRange)
        imageURLs = try c.decodeIfPresent([String].self, forKey: .imageURLs) ?? []
        videoURLs = try c.decodeIfPresent([String].self, forKey: .videoURLs) ?? []
        thumbnailURL = try c.decodeIfPresent(String.self, forKey: .thumbnailURL).nonEmpty ?? imageURLs.first
        phoneNumber = try c.decodeIfPresent(String.self, forKey: .phoneNumber).nonEmpty
        email = try c.decodeIfPresent(String.self, forKey: .email).nonEmpty
        website = try c.decodeIfPresent(String.self, forKey: .website).nonEmpty
        whatsappNumber = try c.decodeIfPresent(String.self, forKey: .whatsappNumber).nonEmpty
        instagramURL = try c.decodeIfPresent(String.self, forKey: .instagramURL).nonEmpty
        facebookURL = try c.decodeIfPresent(String.self, forKey: .facebookURL).nonEmpty
        contentVerified = try c.decodeIfPresent(Bool.self, forKey: .contentVerified) ?? false
        amenities = try c.decodeIfPresent([String].self, forKey: .amenities) ?? []
        tags = try c.decodeIfPresent([String].self, forKey: .tags) ?? []
        rating = (try? Self.decodeFlexibleDouble(c, .rating)) ?? 0
        reviewsCount = try c.decodeIfPresent(Int.self, forKey: .reviewsCount) ?? 0
        businessTier = try c.decodeIfPresent(String.self, forKey: .businessTier) ?? "none"
        isFeatured = try c.decodeIfPresent(Bool.self, forKey: .isFeatured) ?? false
        isVerified = try c.decodeIfPresent(Bool.self, forKey: .isVerified) ?? false
        viewsCount = try c.decodeIfPresent(Int.self, forKey: .viewsCount) ?? 0
        favoritesCount = try c.decodeIfPresent(Int.self, forKey: .favoritesCount) ?? 0
        scheduleJSON = Self.decodeScheduleJSON(c, .scheduleJSON)
        bookingPlatforms = ((try? c.decodeIfPresent([BookingLinkDTO].self, forKey: .bookingLinks)) ?? nil)?.map(\.platform) ?? []
    }

    /// Postgres devuelve la columna JSONB ya como objeto anidado, no como string escapado —
    /// lo volvemos a codificar a texto porque así lo espera `Place.scheduleJSON` (ver ModelsPlace.swift).
    private static func decodeScheduleJSON(
        _ container: KeyedDecodingContainer<CodingKeys>,
        _ key: CodingKeys
    ) -> String? {
        guard let dict = try? container.decodeIfPresent([String: String].self, forKey: key) else {
            return nil
        }
        guard let data = try? JSONEncoder().encode(dict) else { return nil }
        return String(data: data, encoding: .utf8)
    }

    private static func decodeFlexibleDouble(
        _ container: KeyedDecodingContainer<CodingKeys>,
        _ key: CodingKeys
    ) throws -> Double {
        if let value = try? container.decode(Double.self, forKey: key) {
            return value
        }
        let text = try container.decode(String.self, forKey: key)
        guard let value = Double(text) else {
            throw DecodingError.dataCorruptedError(
                forKey: key, in: container, debugDescription: "Se esperaba un número, se recibió \"\(text)\""
            )
        }
        return value
    }
}

struct PlacesResponse: Decodable {
    let success: Bool
    let places: [PlaceDTO]
}

enum PlaceAPIError: Error {
    case badResponse
    case server(status: Int)
}

extension Optional where Wrapped == String {
    /// El panel a veces guarda "" en vez de null: se trata igual que vacío.
    var nonEmpty: String? {
        guard let value = self?.trimmingCharacters(in: .whitespacesAndNewlines), !value.isEmpty else { return nil }
        return value
    }
}

enum PlaceAPIService {
    /// API público del panel (web-admin/ en el VPS). Las lecturas no piden contraseña a propósito.
    static let baseURL = URL(string: "https://panel.tequismagico.com/api")!

    static let session: URLSession = {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 20
        config.requestCachePolicy = .reloadIgnoringLocalCacheData
        return URLSession(configuration: config)
    }()

    static func get(_ url: URL) async throws -> Data {
        let (data, response) = try await session.data(from: url)
        guard let http = response as? HTTPURLResponse else { throw PlaceAPIError.badResponse }
        guard (200..<300).contains(http.statusCode) else { throw PlaceAPIError.server(status: http.statusCode) }
        return data
    }

    static func fetchPlaces() async throws -> [PlaceDTO] {
        var components = URLComponents(url: baseURL.appendingPathComponent("places"), resolvingAgainstBaseURL: false)!
        components.queryItems = [URLQueryItem(name: "limit", value: "1000")]
        let data = try await get(components.url!)
        return try decodePlaces(data)
    }

    static func decodePlaces(_ data: Data) throws -> [PlaceDTO] {
        try JSONDecoder().decode(PlacesResponse.self, from: data).places
    }
}
