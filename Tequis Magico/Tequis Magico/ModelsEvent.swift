//
//  Event.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import Foundation
import SwiftData
import CoreLocation

/// Modelo para eventos en Tequisquiapan
@Model
final class Event {
    var id: UUID
    var title: String
    var shortDescription: String
    var fullDescription: String
    
    // MARK: - Fechas
    var startDate: Date
    var endDate: Date
    var isRecurring: Bool
    var recurrenceRule: String? // iCal format
    
    // MARK: - Ubicación
    var locationName: String?
    var latitude: Double?
    var longitude: Double?
    var address: String?
    
    // MARK: - Categoría
    var category: String // Festival, Feria, Concierto, etc.
    var tags: [String]
    
    // MARK: - Medios
    var imageURLs: [String]
    var thumbnailURL: String?
    
    // MARK: - Tickets/Acceso
    var isFree: Bool
    var ticketPrice: String? // "Desde $50" o rango
    var ticketURL: String?
    var requiresReservation: Bool
    
    // MARK: - Metadata
    var createdAt: Date
    var updatedAt: Date
    var isActive: Bool
    var isFeatured: Bool
    var viewsCount: Int
    
    // MARK: - Organizer
    var organizerName: String?
    var organizerContact: String?

    /// El mismo slug que la web (`/evento/<slug>`), asignado en `SyncService`.
    var slug: String = ""
    /// Guardado en "Mi viaje" (como en la web, se pueden guardar eventos). Solo en el teléfono.
    var isFavorite: Bool = false
    var savedAt: Date?

    init(
        id: UUID = UUID(),
        title: String,
        shortDescription: String,
        fullDescription: String,
        startDate: Date,
        endDate: Date,
        isRecurring: Bool = false,
        recurrenceRule: String? = nil,
        locationName: String? = nil,
        latitude: Double? = nil,
        longitude: Double? = nil,
        address: String? = nil,
        category: String,
        tags: [String] = [],
        imageURLs: [String] = [],
        thumbnailURL: String? = nil,
        isFree: Bool = false,
        ticketPrice: String? = nil,
        ticketURL: String? = nil,
        requiresReservation: Bool = false,
        createdAt: Date = Date(),
        updatedAt: Date = Date(),
        isActive: Bool = true,
        isFeatured: Bool = false,
        viewsCount: Int = 0,
        organizerName: String? = nil,
        organizerContact: String? = nil
    ) {
        self.id = id
        self.title = title
        self.shortDescription = shortDescription
        self.fullDescription = fullDescription
        self.startDate = startDate
        self.endDate = endDate
        self.isRecurring = isRecurring
        self.recurrenceRule = recurrenceRule
        self.locationName = locationName
        self.latitude = latitude
        self.longitude = longitude
        self.address = address
        self.category = category
        self.tags = tags
        self.imageURLs = imageURLs
        self.thumbnailURL = thumbnailURL
        self.isFree = isFree
        self.ticketPrice = ticketPrice
        self.ticketURL = ticketURL
        self.requiresReservation = requiresReservation
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.isActive = isActive
        self.isFeatured = isFeatured
        self.viewsCount = viewsCount
        self.organizerName = organizerName
        self.organizerContact = organizerContact
    }
    
    // MARK: - Fechas como días
    // El API guarda cada fecha como medianoche UTC del día del evento (2026-05-07T00:00:00Z): igual que la
    // web, se toma solo el día (YYYY-MM-DD) y se compara contra "hoy" en Tequisquiapan. Con la hora local
    // del teléfono, el 7 de mayo salía como 6 de mayo en México.
    var startDay: String { EventDates.day(startDate) }
    var endDay: String { EventDates.day(endDate) }

    var status: EventStatus {
        let today = EventDates.today()
        if endDay < today { return .past }
        if startDay > today { return .upcoming }
        return .happening
    }

    var isUpcoming: Bool { status == .upcoming }
    var isHappening: Bool { status == .happening }
    var isPast: Bool { status == .past }

    /// "7 al 24 de mayo de 2026", como `formatDateRange` de la web.
    var dateRangeText: String { EventDates.range(startDay, endDay) }

    var coordinate: CLLocationCoordinate2D? {
        guard let latitude, let longitude else { return nil }
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    var webURL: URL {
        URL(string: "https://tequismagico.com/evento/\(slug.isEmpty ? Slug.make(title) : slug)")!
    }
}

nonisolated enum EventStatus {
    case upcoming, happening, past

    var label: String {
        switch self {
        case .upcoming: "Próximamente"
        case .happening: "Está pasando"
        case .past: "Ya pasó"
        }
    }
}

nonisolated enum EventDates {
    private static let utc = TimeZone(identifier: "UTC")!
    private static let tequis = TimeZone(identifier: "America/Mexico_City")!
    private static let mx = Locale(identifier: "es_MX")

    private static func formatter(_ tz: TimeZone, _ format: String) -> DateFormatter {
        let f = DateFormatter()
        f.locale = mx
        f.timeZone = tz
        f.dateFormat = format
        return f
    }

    private static let dayUTC = formatter(utc, "yyyy-MM-dd")
    private static let dayTequis = formatter(tequis, "yyyy-MM-dd")

    static func day(_ date: Date) -> String { dayUTC.string(from: date) }
    static func today(_ now: Date = Date()) -> String { dayTequis.string(from: now) }
    static func date(_ day: String) -> Date { dayUTC.date(from: day) ?? Date() }

    /// Número del día y nombre del mes ("7", "mayo"), para la fecha grande de los renglones.
    static func dayNumber(_ day: String) -> String { String(Int(day.suffix(2)) ?? 0) }
    static func monthName(_ day: String) -> String { formatter(utc, "LLLL").string(from: date(day)) }

    static func range(_ start: String, _ end: String) -> String {
        let full = formatter(utc, "d 'de' MMMM 'de' yyyy")
        if start == end { return full.string(from: date(start)) }
        let sameYear = start.prefix(4) == end.prefix(4)
        let sameMonth = sameYear && start.dropFirst(5).prefix(2) == end.dropFirst(5).prefix(2)
        if sameMonth { return "\(dayNumber(start)) al \(full.string(from: date(end)))" }
        if sameYear { return "\(formatter(utc, "d 'de' MMMM").string(from: date(start))) al \(full.string(from: date(end)))" }
        return "\(full.string(from: date(start))) al \(full.string(from: date(end)))"
    }
}

// MARK: - Sincronización con el API
extension Event {
    convenience init(dto: EventDTO) {
        self.init(
            id: dto.id,
            title: dto.title,
            shortDescription: dto.shortDescription,
            fullDescription: dto.fullDescription,
            startDate: dto.startDate,
            endDate: dto.endDate,
            isRecurring: dto.isRecurring,
            recurrenceRule: dto.recurrenceRule,
            locationName: dto.locationName,
            latitude: dto.latitude,
            longitude: dto.longitude,
            address: dto.address,
            category: dto.category,
            tags: dto.tags,
            imageURLs: dto.imageURLs,
            thumbnailURL: dto.thumbnailURL,
            isFree: dto.isFree,
            ticketPrice: dto.ticketPrice,
            ticketURL: dto.ticketURL,
            requiresReservation: dto.requiresReservation,
            isFeatured: dto.isFeatured,
            viewsCount: dto.viewsCount,
            organizerName: dto.organizerName,
            organizerContact: dto.organizerContact
        )
    }

    /// Actualiza este evento ya guardado con los datos frescos del API (conserva el `id`).
    func apply(_ dto: EventDTO) {
        title = dto.title
        shortDescription = dto.shortDescription
        fullDescription = dto.fullDescription
        startDate = dto.startDate
        endDate = dto.endDate
        isRecurring = dto.isRecurring
        recurrenceRule = dto.recurrenceRule
        locationName = dto.locationName
        latitude = dto.latitude
        longitude = dto.longitude
        address = dto.address
        category = dto.category
        tags = dto.tags
        imageURLs = dto.imageURLs
        thumbnailURL = dto.thumbnailURL
        isFree = dto.isFree
        ticketPrice = dto.ticketPrice
        ticketURL = dto.ticketURL
        requiresReservation = dto.requiresReservation
        isFeatured = dto.isFeatured
        viewsCount = dto.viewsCount
        organizerName = dto.organizerName
        organizerContact = dto.organizerContact
        isActive = true
        updatedAt = Date()
    }
}

// MARK: - Sample Data (solo para las vistas previas de Xcode)
extension Event {
    static var sample: Event {
        Event(
            title: "Feria Nacional del Queso y Vino",
            shortDescription: "La feria más importante de la región",
            fullDescription: "Disfruta de la mejor selección de quesos artesanales y vinos de la región. Incluye talleres, degustaciones y música en vivo.",
            startDate: Date().addingTimeInterval(86400 * 30), // En 30 días
            endDate: Date().addingTimeInterval(86400 * 45), // 15 días de duración
            locationName: "Plaza Miguel Hidalgo",
            latitude: 20.5213,
            longitude: -99.8936,
            address: "Centro, Tequisquiapan",
            category: "Feria",
            tags: ["Vino", "Queso", "Gastronomía", "Familiar"],
            isFree: true,
            isFeatured: true,
            organizerName: "Gobierno Municipal de Tequisquiapan"
        )
    }
}
