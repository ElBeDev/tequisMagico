//
//  ContentView.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import SwiftUI
import SwiftData
import CoreSpotlight

enum AppTab: Hashable {
    case home, explore, events, trip, more
}

/// Lo que se abre encima de cualquier pestaña: un lugar desde Spotlight, una liga
/// `tequismagico://place/<uuid>` o `https://tequismagico.com/lugar/<slug>`, o un link dentro de una guía.
enum AppSheet: Identifiable {
    case place(Place)
    case event(Event)
    case guide(Guide)

    var id: String {
        switch self {
        case .place(let p): "p:\(p.id)"
        case .event(let e): "e:\(e.id)"
        case .guide(let g): "g:\(g.slug)"
        }
    }
}

@Observable
@MainActor
final class AppRouter {
    var tab: AppTab = .home
    var sheet: AppSheet?
    /// Categoría que la portada pide abrir en Explorar.
    var exploreCategory: PlaceCategory?
    var exploreSubcategory: String?

    func explore(_ category: PlaceCategory?, subcategory: String? = nil) {
        exploreCategory = category
        exploreSubcategory = subcategory
        tab = .explore
    }
}

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.openURL) private var systemOpenURL
    @Query private var places: [Place]
    @Query private var events: [Event]

    @State private var router = AppRouter()
    @State private var content = ContentStore()
    @State private var locationService = LocationService()
    @State private var offlineBannerMessage: String?
    @State private var didStart = false

    var body: some View {
        TabView(selection: $router.tab) {
            Tab("Inicio", systemImage: "house", value: AppTab.home) {
                HomeView()
            }
            Tab("Explorar", systemImage: "map", value: AppTab.explore) {
                ExploreView()
            }
            Tab("Eventos", systemImage: "calendar", value: AppTab.events) {
                EventsView()
            }
            Tab("Mi viaje", systemImage: "heart", value: AppTab.trip) {
                TripView()
            }
            Tab("Más", systemImage: "ellipsis", value: AppTab.more) {
                MoreView()
            }
        }
        .tint(.tmGreen)
        .environment(router)
        .environment(content)
        .environment(locationService)
        .environment(\.openURL, OpenURLAction { handle($0) })
        .overlay(alignment: .top) {
            if let message = offlineBannerMessage {
                OfflineBanner(message: message) {
                    withAnimation { offlineBannerMessage = nil }
                }
                .padding(.top, 8)
                .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .task {
            guard !didStart else { return }
            didStart = true
            #if DEBUG
            // Para revisar pantallas y sacar capturas: `-tab explore|events|trip|more`.
            switch UserDefaults.standard.string(forKey: "tab") {
            case "explore": router.tab = .explore
            case "events": router.tab = .events
            case "trip": router.tab = .trip
            case "more": router.tab = .more
            default: break
            }
            // `-place <slug>` abre una ficha (simctl openurl pide confirmación y no se puede tocar).
            if let slug = UserDefaults.standard.string(forKey: "place") {
                try? await Task.sleep(for: .seconds(1))
                if let place = places.first(where: { $0.slug == slug }) { router.sheet = .place(place) }
            }
            // `-demoTrip YES`: guarda unos lugares confirmados para la captura de "Mi viaje".
            if UserDefaults.standard.bool(forKey: "demoTrip"), !places.contains(where: \.isFavorite) {
                let picks = ["plaza-miguel-hidalgo", "templo-de-santa-maria-de-la-asuncion", "parque-la-pila", "mercado-artesanal-telesforo-trejo", "freixenet-mexico"]
                for (i, slug) in picks.enumerated() {
                    if let place = places.first(where: { $0.slug == slug }) {
                        place.isFavorite = true
                        place.savedAt = Date().addingTimeInterval(Double(i))
                    }
                }
            }
            if let slug = UserDefaults.standard.string(forKey: "guide"),
               let guide = content.guides.first(where: { $0.slug == slug }) {
                router.sheet = .guide(guide)
            }
            if let slug = UserDefaults.standard.string(forKey: "event") {
                try? await Task.sleep(for: .seconds(1))
                if let event = events.first(where: { $0.slug == slug }) { router.sheet = .event(event) }
            }
            #endif
            await SyncService.loadBundledSeedIfEmpty(into: modelContext)
            Task { await content.refresh() }
            let placesOK = await SyncService.syncPlaces(into: modelContext)
            let eventsOK = await SyncService.syncEvents(into: modelContext)
            if !placesOK || !eventsOK {
                withAnimation { offlineBannerMessage = "Sin conexión: te mostramos lo que ya estaba guardado" }
            }
        }
        .onOpenURL { url in _ = handle(url) }
        .onContinueUserActivity(CSSearchableItemActionType) { activity in
            guard let identifier = activity.userInfo?[CSSearchableItemActivityIdentifier] as? String,
                  let id = UUID(uuidString: identifier),
                  let place = places.first(where: { $0.id == id }) else { return }
            router.sheet = .place(place)
        }
        .sheet(item: $router.sheet) { sheet in
            NavigationStack {
                Group {
                    switch sheet {
                    case .place(let place): PlaceDetailView(place: place)
                    case .event(let event): EventDetailView(event: event)
                    case .guide(let guide): GuideDetailView(guide: guide)
                    }
                }
                .tmDestinations()
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Cerrar") { router.sheet = nil }
                            .font(TMFont.sans(.body, weight: .medium))
                    }
                }
            }
            .environment(router)
            .environment(content)
            .environment(locationService)
            .environment(\.openURL, OpenURLAction { handle($0) })
        }
    }

    /// Abre dentro de la app lo que la app tiene (lugares, eventos, guías) y lo demás en Safari.
    /// Las guías traen links con la ruta de la web (`/lugar/plaza-miguel-hidalgo`), así que una liga
    /// a la ficha de la web y una dentro de una guía llevan al mismo lugar.
    private func handle(_ url: URL) -> OpenURLAction.Result {
        if url.scheme == "tequismagico", url.host() == "place",
           let id = UUID(uuidString: url.lastPathComponent),
           let place = places.first(where: { $0.id == id }) {
            router.sheet = .place(place)
            return .handled
        }

        let isSite = url.host() == nil || url.host() == "tequismagico.com" || url.host() == "www.tequismagico.com"
        if isSite && (url.scheme == nil || url.scheme == "https" || url.scheme == "http") {
            let parts = url.pathComponents.filter { $0 != "/" }
            if parts.count == 2 {
                switch parts[0] {
                case "lugar":
                    if let place = places.first(where: { $0.slug == parts[1] && $0.isActive }) {
                        router.sheet = .place(place)
                        return .handled
                    }
                case "evento":
                    if let event = events.first(where: { $0.slug == parts[1] }) {
                        router.sheet = .event(event)
                        return .handled
                    }
                case "guias":
                    if let guide = content.guides.first(where: { $0.slug == parts[1] }) {
                        router.sheet = .guide(guide)
                        return .handled
                    }
                case "lugares":
                    if let category = PlaceCategory.browsable.first(where: { $0.slug == parts[1] }) {
                        router.sheet = nil
                        router.explore(category)
                        return .handled
                    }
                default: break
                }
            }
            if url.host() == nil {
                // Ruta suelta de una guía que la app no tiene (/por-que-tequis, /guia-practica…): a la web.
                let absolute = URL(string: "https://tequismagico.com\(url.path())\(url.fragment().map { "#\($0)" } ?? "")")
                return absolute.map { .systemAction($0) } ?? .discarded
            }
        }
        return .systemAction
    }
}

// MARK: - Aviso de "sin conexión"
private struct OfflineBanner: View {
    let message: String
    let onDismiss: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "wifi.slash")
            Text(message)
                .font(TMFont.sans(.small, weight: .medium))
            Spacer(minLength: 0)
            Button(action: onDismiss) {
                Image(systemName: "xmark").font(.caption.weight(.semibold))
            }
            .accessibilityLabel("Cerrar aviso")
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.tmInk, in: Capsule())
        .foregroundStyle(.tmBg)
        .padding(.horizontal, 16)
        .task {
            try? await Task.sleep(for: .seconds(5))
            withAnimation { onDismiss() }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Place.self, Event.self], inMemory: true)
}
