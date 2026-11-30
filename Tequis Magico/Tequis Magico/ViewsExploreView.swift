//
//  ExploreView.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//
//  "Explora" de la web: lista o mapa de todos los lugares, con filtros por categoría y por tipo,
//  buscador y "Cerca de mí".
//

import SwiftUI
import SwiftData
import MapKit

/// Últimas búsquedas del usuario, guardadas en UserDefaults (más reciente primero, sin duplicados).
enum SearchHistory {
    private static let key = "explore.searchHistory"
    private static let limit = 5

    static func load() -> [String] {
        UserDefaults.standard.stringArray(forKey: key) ?? []
    }

    static func add(_ term: String, to history: [String]) -> [String] {
        var updated = history.filter { $0.lowercased() != term.lowercased() }
        updated.insert(term, at: 0)
        updated = Array(updated.prefix(limit))
        UserDefaults.standard.set(updated, forKey: key)
        return updated
    }
}

struct ExploreView: View {
    @Environment(AppRouter.self) private var router
    @State private var path = NavigationPath()
    @State private var category: PlaceCategory?
    @State private var subcategory: String?

    var body: some View {
        NavigationStack(path: $path) {
            PlaceBrowser(category: $category, subcategory: $subcategory, title: "Explorar", allowsCategoryChange: true)
                .tmDestinations()
        }
        .onAppear(perform: takeRouterFilter)
        .onChange(of: router.exploreCategory) { _, _ in takeRouterFilter() }
        .onChange(of: router.exploreSubcategory) { _, _ in takeRouterFilter() }
    }

    /// La portada pide abrir Explorar en una categoría o tipo ("Dónde comer", "Ver balnearios").
    private func takeRouterFilter() {
        guard router.exploreCategory != nil || router.exploreSubcategory != nil else { return }
        category = router.exploreCategory
        subcategory = router.exploreSubcategory
        router.exploreCategory = nil
        router.exploreSubcategory = nil
        path = NavigationPath()
    }
}

/// Lista de una sola categoría (links `/lugares/<categoría>` dentro de la app).
struct CategoryView: View {
    let category: PlaceCategory
    @State private var selected: PlaceCategory?
    @State private var subcategory: String?

    var body: some View {
        PlaceBrowser(category: $selected, subcategory: $subcategory, title: category.label, allowsCategoryChange: false)
            .onAppear { selected = category }
    }
}

struct PlaceBrowser: View {
    @Binding var category: PlaceCategory?
    @Binding var subcategory: String?
    let title: String
    let allowsCategoryChange: Bool

    @Environment(\.modelContext) private var modelContext
    @Environment(LocationService.self) private var locationService
    @Query(filter: #Predicate<Place> { $0.isActive }, sort: \Place.name) private var places: [Place]

    @State private var searchText = ""
    @State private var searchHistory: [String] = SearchHistory.load()
    #if DEBUG
    @State private var showsMap = UserDefaults.standard.bool(forKey: "map") // `-map YES` para capturas
    #else
    @State private var showsMap = false
    #endif
    @State private var sortByDistance = false
    @State private var showFarAwayAlert = false
    @State private var camera: MapCameraPosition = .region(TequisMap.town)

    private var inCategory: [Place] {
        guard let category else { return places }
        return places.filter { $0.category == category }
    }

    private var filteredPlaces: [Place] {
        var result = inCategory
        if let subcategory {
            result = result.filter { $0.subcategory == subcategory }
        }
        let query = Slug.fold(searchText.trimmingCharacters(in: .whitespaces))
        if !query.isEmpty {
            result = result.filter { place in
                [place.name, place.shortDescription, place.address, place.subcategory]
                    .contains { Slug.fold($0).contains(query) }
                    || place.featureKeys.contains { Slug.fold($0).contains(query) }
            }
        }
        if sortByDistance && locationService.isNearTequisquiapan {
            result.sort {
                (locationService.distanceInKilometers(from: $0.coordinate) ?? .greatestFiniteMagnitude) <
                (locationService.distanceInKilometers(from: $1.coordinate) ?? .greatestFiniteMagnitude)
            }
        } else {
            // Primero los destacados confirmados y luego lo confirmado; dentro, por nombre.
            result.sort { lhs, rhs in
                let l = (lhs.isFeatured && lhs.contentVerified) ? 2 : (lhs.contentVerified ? 1 : 0)
                let r = (rhs.isFeatured && rhs.contentVerified) ? 2 : (rhs.contentVerified ? 1 : 0)
                if l != r { return l > r }
                return lhs.name.compare(rhs.name, locale: Locale(identifier: "es_MX")) == .orderedAscending
            }
        }
        return result
    }

    /// Nombres y tipos que contienen lo escrito, para autocompletar.
    private var searchSuggestions: [String] {
        let query = Slug.fold(searchText)
        guard !query.isEmpty else { return [] }
        var suggestions = Set<String>()
        for place in places {
            if Slug.fold(place.name).contains(query) { suggestions.insert(place.name) }
            if Slug.fold(place.subcategory).contains(query) { suggestions.insert(place.subcategory) }
        }
        return Array(suggestions).sorted().prefix(6).map { $0 }
    }

    var body: some View {
        let results = filteredPlaces
        VStack(spacing: 0) {
            filters
            if showsMap {
                PlacesMap(places: results, showsUser: sortByDistance, camera: $camera)
                    .onAppear { camera = .region(TequisMap.region(fitting: results)) }
                    .onChange(of: results.map(\.id)) { _, _ in
                        withAnimation { camera = .region(TequisMap.region(fitting: results)) }
                    }
            } else {
                list(results)
            }
        }
        .tmScreen()
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(showsMap ? .inline : .large)
        .toolbar {
            if showsMap {
                ToolbarItem(placement: .principal) {
                    Text(title)
                        .font(.custom(TMFont.display, size: 19, relativeTo: .headline))
                        .foregroundStyle(.tmInk)
                }
            }
        }
        .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Busca un lugar, un tipo, “alberca”…")
        .searchSuggestions {
            if searchText.isEmpty {
                ForEach(searchHistory, id: \.self) { term in
                    Label(term, systemImage: "clock").searchCompletion(term)
                }
            } else {
                ForEach(searchSuggestions, id: \.self) { Text($0).searchCompletion($0) }
            }
        }
        .onSubmit(of: .search) {
            let term = searchText.trimmingCharacters(in: .whitespaces)
            if !term.isEmpty { searchHistory = SearchHistory.add(term, to: searchHistory) }
        }
        .onChange(of: category) { _, _ in subcategory = nil }
        .onChange(of: locationService.userLocation) { _, newLocation in
            guard newLocation != nil else { return }
            if locationService.isNearTequisquiapan {
                sortByDistance = true
                if let location = newLocation, showsMap {
                    withAnimation {
                        camera = .region(MKCoordinateRegion(center: location.coordinate, span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)))
                    }
                }
            } else {
                sortByDistance = false
                showFarAwayAlert = true
            }
        }
        .alert("Pareces estar lejos de Tequisquiapan", isPresented: $showFarAwayAlert) {
            Button("Entendido", role: .cancel) {}
        } message: {
            Text("“Cerca de mí” sirve cuando ya estés por aquí. Actívalo de nuevo cuando llegues.")
        }
        .alert("Sin acceso a tu ubicación", isPresented: Binding(
            get: { locationService.showDeniedAlert },
            set: { locationService.showDeniedAlert = $0 }
        )) {
            Button("Abrir Ajustes") {
                if let url = URL(string: UIApplication.openSettingsURLString) { UIApplication.shared.open(url) }
            }
            Button("Ahora no", role: .cancel) {}
        } message: {
            Text("Para ordenar los lugares por distancia, permite el acceso a tu ubicación en Ajustes.")
        }
    }

    // MARK: - Filtros

    private var filters: some View {
        VStack(alignment: .leading, spacing: 10) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    TMChip(title: showsMap ? "Lista" : "Mapa", systemImage: showsMap ? "list.bullet" : "map") {
                        withAnimation(.snappy) { showsMap.toggle() }
                    }
                    TMChip(title: "Cerca de mí", isSelected: sortByDistance, systemImage: sortByDistance ? "location.fill" : "location") {
                        toggleSortByDistance()
                    }
                    if allowsCategoryChange {
                        TMChip(title: "Todo", isSelected: category == nil) { category = nil }
                        ForEach(PlaceCategory.browsable, id: \.self) { c in
                            if places.contains(where: { $0.category == c }) {
                                TMChip(title: c.label, isSelected: category == c) {
                                    category = category == c ? nil : c
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, TMSpacing.margin)
            }
            if category != nil || subcategory != nil {
                let subs = Subcategory.of(inCategory)
                if subs.count > 1 || subcategory != nil {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(subs, id: \.key) { sub in
                                TMChip(title: "\(Subcategory.plural(sub.key)) \(sub.count)", isSelected: subcategory == sub.key) {
                                    subcategory = subcategory == sub.key ? nil : sub.key
                                }
                            }
                        }
                        .padding(.horizontal, TMSpacing.margin)
                    }
                }
            }
        }
        .padding(.vertical, 10)
    }

    private func toggleSortByDistance() {
        if sortByDistance {
            sortByDistance = false
        } else if locationService.isNearTequisquiapan {
            sortByDistance = true
        } else if locationService.userLocation != nil {
            showFarAwayAlert = true
        } else {
            locationService.requestLocation()
        }
    }

    // MARK: - Lista

    @ViewBuilder
    private func list(_ results: [Place]) -> some View {
        if results.isEmpty {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    Text("No encontramos nada").tmTitle()
                    Text(searchText.isEmpty ? "Prueba con otra categoría." : "Prueba con otra palabra, o busca por tipo: “viñedo”, “hotel”, “café”.")
                        .tmBody()
                        .foregroundStyle(.tmMuted)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(TMSpacing.margin)
                .padding(.top, 40)
            }
        } else {
            ScrollView {
                VStack(alignment: .leading, spacing: 6) {
                    Text(results.count == 1 ? "1 lugar" : "\(results.count) lugares")
                        .tmMeta()
                        .foregroundStyle(.tmMuted)
                        .padding(.horizontal, TMSpacing.margin)
                    if let category, subcategory == nil, searchText.isEmpty {
                        Text(category.blurb)
                            .tmLead()
                            .padding(.horizontal, TMSpacing.margin)
                            .padding(.bottom, 12)
                    }
                    LazyVStack(spacing: 40) {
                        ForEach(results) { place in
                            PlaceCard(
                                place: place,
                                distanceKM: sortByDistance ? locationService.distanceInKilometers(from: place.coordinate) : nil
                            )
                        }
                    }
                    .padding(.horizontal, TMSpacing.margin)
                    .padding(.vertical, 12)
                }
            }
            .scrollDismissesKeyboard(.immediately)
            .refreshable {
                await SyncService.syncPlaces(into: modelContext)
            }
        }
    }
}

#Preview {
    ExploreView()
        .modelContainer(for: [Place.self], inMemory: true)
        .environment(AppRouter())
        .environment(LocationService())
}
