//
//  SpotlightIndexer.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import Foundation
import CoreSpotlight
import UIKit

/// Indexa los lugares activos en Spotlight (búsqueda del sistema). Cada `CSSearchableItem`
/// usa `place.id.uuidString` como identificador único, así `CSSearchableItemActionType` en
/// `ContentView` puede resolverlo de vuelta al mismo lugar que abre el deep link.
enum SpotlightIndexer {
    private static let domainIdentifier = "com.tequismagico.places"

    static func reindexAll(_ places: [Place], removedIDs: [String] = []) async {
        guard CSSearchableIndex.isIndexingAvailable() else { return }

        if !removedIDs.isEmpty {
            await deleteItems(withIdentifiers: removedIDs)
        }

        let activePlaces = places.filter(\.isActive)
        var items: [CSSearchableItem] = []
        items.reserveCapacity(activePlaces.count)
        for place in activePlaces {
            items.append(await searchableItem(for: place))
        }

        await indexItems(items)
    }

    private static func searchableItem(for place: Place) async -> CSSearchableItem {
        let attributeSet = CSSearchableItemAttributeSet(contentType: .item)
        attributeSet.title = place.name
        attributeSet.contentDescription = place.shortDescription
        attributeSet.keywords = ([place.category.label, place.subcategory] + place.tags).filter { !$0.isEmpty }
        attributeSet.namedLocation = place.fullAddress
        attributeSet.latitude = NSNumber(value: place.latitude)
        attributeSet.longitude = NSNumber(value: place.longitude)
        attributeSet.supportsNavigation = true

        // Solo la miniatura que ya esté en memoria: descargar las ~170 fotos en cada sync cargaba de
        // más al servidor (cada foto nueva la genera el optimizador de la web).
        if let thumbnailURL = place.thumbnailURL {
            var image = await ImageCache.shared.cachedImage(for: thumbnailURL, width: .thumb)
            if image == nil { image = await ImageCache.shared.cachedImage(for: thumbnailURL, width: .card) }
            attributeSet.thumbnailData = image?.jpegData(compressionQuality: 0.7)
        }

        let item = CSSearchableItem(
            uniqueIdentifier: place.id.uuidString,
            domainIdentifier: domainIdentifier,
            attributeSet: attributeSet
        )
        item.expirationDate = .distantFuture
        return item
    }

    private static func indexItems(_ items: [CSSearchableItem]) async {
        guard !items.isEmpty else { return }
        await withCheckedContinuation { continuation in
            CSSearchableIndex.default().indexSearchableItems(items) { _ in
                continuation.resume()
            }
        }
    }

    private static func deleteItems(withIdentifiers identifiers: [String]) async {
        await withCheckedContinuation { continuation in
            CSSearchableIndex.default().deleteSearchableItems(withIdentifiers: identifiers) { _ in
                continuation.resume()
            }
        }
    }
}
