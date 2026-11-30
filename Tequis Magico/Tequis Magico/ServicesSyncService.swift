//
//  SyncService.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import Foundation
import SwiftData

/// Sincroniza `Place`/`Event` contra el API del panel (upsert por id, poda lo que ya no viene activo).
/// No toca nada si el fetch falla, para no perder lo guardado sin conexión.
enum SyncService {
    @discardableResult
    @MainActor
    static func syncPlaces(into context: ModelContext) async -> Bool {
        guard let remote = try? await PlaceAPIService.fetchPlaces() else { return false }
        await upsertPlaces(remote, into: context)
        return true
    }

    @discardableResult
    @MainActor
    static func syncEvents(into context: ModelContext) async -> Bool {
        guard let remote = try? await EventAPIService.fetchEvents() else { return false }
        upsertEvents(remote, into: context)
        return true
    }

    /// Primer arranque sin nada guardado: carga la copia que viaja en la app (`Seed/`, generada con
    /// `node deploy/app-snapshot.mjs`), que es la misma información del API de ese día. Antes aquí se
    /// cargaban 50 lugares escritos a mano, varios con datos equivocados o ya dados de baja.
    @MainActor
    static func loadBundledSeedIfEmpty(into context: ModelContext) async {
        let placeCount = (try? context.fetchCount(FetchDescriptor<Place>())) ?? 0
        if placeCount == 0,
           let url = Bundle.main.url(forResource: "seed-places", withExtension: "json"),
           let data = try? Data(contentsOf: url),
           let dtos = try? PlaceAPIService.decodePlaces(data) {
            await upsertPlaces(dtos, into: context)
        }
        let eventCount = (try? context.fetchCount(FetchDescriptor<Event>())) ?? 0
        if eventCount == 0,
           let url = Bundle.main.url(forResource: "seed-events", withExtension: "json"),
           let data = try? Data(contentsOf: url),
           let dtos = try? EventAPIService.decodeEvents(data) {
            upsertEvents(dtos, into: context)
        }
    }

    @MainActor
    private static func upsertPlaces(_ remote: [PlaceDTO], into context: ModelContext) async {
        let existing = (try? context.fetch(FetchDescriptor<Place>())) ?? []
        let byID = Dictionary(existing.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        for dto in remote {
            if let place = byID[dto.id] {
                place.apply(dto)
            } else {
                context.insert(Place(dto: dto))
            }
        }
        var removedIDs: [String] = []
        if !remote.isEmpty {
            let remoteIDs = Set(remote.map(\.id))
            for place in existing where !remoteIDs.contains(place.id) {
                removedIDs.append(place.id.uuidString)
                context.delete(place)
            }
        }
        let current = (try? context.fetch(FetchDescriptor<Place>())) ?? []
        Slug.assign(current, id: \.id, base: \.name) { place, slug in
            if place.slug != slug { place.slug = slug }
        }
        try? context.save()
        await SpotlightIndexer.reindexAll(current, removedIDs: removedIDs)
    }

    @MainActor
    private static func upsertEvents(_ remote: [EventDTO], into context: ModelContext) {
        let existing = (try? context.fetch(FetchDescriptor<Event>())) ?? []
        let byID = Dictionary(existing.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        for dto in remote {
            if let event = byID[dto.id] {
                event.apply(dto)
            } else {
                context.insert(Event(dto: dto))
            }
        }
        if !remote.isEmpty {
            let remoteIDs = Set(remote.map(\.id))
            for event in existing where !remoteIDs.contains(event.id) {
                context.delete(event)
            }
        }
        let current = (try? context.fetch(FetchDescriptor<Event>())) ?? []
        Slug.assign(current, id: \.id, base: \.title) { event, slug in
            if event.slug != slug { event.slug = slug }
        }
        try? context.save()
    }
}
