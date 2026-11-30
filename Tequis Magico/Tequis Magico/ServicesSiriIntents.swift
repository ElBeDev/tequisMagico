//
//  SiriIntents.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import AppIntents

/// Categoría como parámetro de Siri — usa los mismos códigos cortos que el API (ver dbValue en ModelsPlaceCategory.swift).
enum PlaceCategoryOption: String, AppEnum {
    case turistico, experiencias, gastronomia, hospedaje, compras

    static var typeDisplayRepresentation: TypeDisplayRepresentation = "Categoría"
    static var caseDisplayRepresentations: [PlaceCategoryOption: DisplayRepresentation] = [
        .turistico: "Sitios Turísticos",
        .experiencias: "Experiencias",
        .gastronomia: "Gastronomía",
        .hospedaje: "Hospedaje",
        .compras: "Compras",
    ]
}

struct SearchPlacesIntent: AppIntent {
    static var title: LocalizedStringResource = "Buscar lugares en Tequisquiapan Mágico"
    static var description = IntentDescription("Recomienda lugares destacados de una categoría en Tequisquiapan.")

    @Parameter(title: "Categoría")
    var category: PlaceCategoryOption?

    static var parameterSummary: some ParameterSummary {
        Summary("Buscar \(\.$category) en Tequisquiapan")
    }

    func perform() async throws -> some IntentResult & ProvidesDialog {
        guard let places = try? await PlaceAPIService.fetchPlaces() else {
            return .result(dialog: "No pude conectarme con Tequisquiapan Mágico. Intenta de nuevo con conexión a internet.")
        }

        let filtered = category.map { cat in places.filter { $0.category == cat.rawValue } } ?? places
        // Primero los destacados con datos confirmados; las calificaciones de la base no son reales.
        let top = filtered
            .sorted { lhs, rhs in
                let l = (lhs.isFeatured ? 2 : 0) + (lhs.contentVerified ? 1 : 0)
                let r = (rhs.isFeatured ? 2 : 0) + (rhs.contentVerified ? 1 : 0)
                return l != r ? l > r : lhs.name < rhs.name
            }
            .prefix(3)
            .map(\.name)

        if top.isEmpty {
            return .result(dialog: "No encontré lugares de esa categoría en Tequisquiapan.")
        }
        return .result(dialog: "Te recomiendo: \(top.joined(separator: ", ")).")
    }
}

struct TodayEventsIntent: AppIntent {
    static var title: LocalizedStringResource = "Eventos de hoy en Tequisquiapan"
    static var description = IntentDescription("Dice qué eventos hay en curso hoy en Tequisquiapan.")

    func perform() async throws -> some IntentResult & ProvidesDialog {
        guard let events = try? await EventAPIService.fetchEvents() else {
            return .result(dialog: "No pude conectarme con Tequisquiapan Mágico. Intenta de nuevo con conexión a internet.")
        }

        // Las fechas del API son días (medianoche UTC): se comparan como días, igual que la agenda.
        let today = EventDates.today()
        let happening = events.filter { EventDates.day($0.startDate) <= today && EventDates.day($0.endDate) >= today }.map(\.title)

        if happening.isEmpty {
            return .result(dialog: "No hay eventos en curso hoy en Tequisquiapan.")
        }
        return .result(dialog: "Hoy hay: \(happening.joined(separator: ", ")).")
    }
}

struct TequisMagicoShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: SearchPlacesIntent(),
            phrases: [
                "Busca lugares en \(.applicationName)",
                "Busca restaurantes en \(.applicationName)",
                "Qué me recomiendas en \(.applicationName)"
            ],
            shortTitle: "Buscar lugares",
            systemImageName: "magnifyingglass"
        )
        AppShortcut(
            intent: TodayEventsIntent(),
            phrases: [
                "Qué eventos hay hoy en \(.applicationName)",
                "Eventos de hoy en \(.applicationName)"
            ],
            shortTitle: "Eventos de hoy",
            systemImageName: "calendar"
        )
    }
}
