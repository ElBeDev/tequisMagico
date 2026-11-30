//
//  RoutesView.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//
//  Rutas temáticas de la web (/rutas): agrupan lugares por tipo y los ordenan como recorrido desde la
//  plaza. Las rutas vienen de la web (`THEMATIC_ROUTES` en web/lib/data.ts, por `/api/app`).
//

import SwiftUI
import SwiftData
import MapKit

struct RoutesListView: View {
    @Environment(ContentStore.self) private var content
    @Query(filter: #Predicate<Place> { $0.isActive }) private var places: [Place]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                TMPageHeader(title: "Rutas", lead: "Recorridos con las paradas en orden, empezando en la plaza.")
                let routes = content.routes.map { ($0, $0.stops(in: places)) }.filter { !$0.1.isEmpty }
                LazyVStack(spacing: 24) {
                    ForEach(routes, id: \.0.slug) { route, stops in
                        NavigationLink(value: route) {
                            StoryCard(image: stops.first?.thumbnailURL, title: route.title, kicker: "\(route.subtitle) · \(stops.count) paradas", width: 320)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .frame(maxWidth: .infinity)
            }
            .padding(.vertical, 12)
        }
        .tmScreen()
        .tmInlineTitle("Rutas")
    }
}

struct RouteDetailView: View {
    let route: RouteDef
    @Query(filter: #Predicate<Place> { $0.isActive }) private var places: [Place]
    @State private var camera: MapCameraPosition = .region(TequisMap.town)

    var body: some View {
        let stops = route.stops(in: places)
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                VStack(alignment: .leading, spacing: 12) {
                    Text(route.title)
                        .tmDisplay()
                        .fixedSize(horizontal: false, vertical: true)
                    Text("\(route.subtitle) · \(stops.count) paradas")
                        .tmLead()
                }
                .padding(.horizontal, TMSpacing.margin)

                PlacesMap(places: stops, numbered: true, camera: $camera)
                    .frame(height: 340)
                    .onAppear { camera = .region(TequisMap.region(fitting: Array(stops.prefix(11)))) }

                if let url = routeURL(stops) {
                    Link(destination: url) {
                        Label("Abrir la ruta en Google Maps", systemImage: "location.north.line")
                    }
                    .buttonStyle(.tmPrimaryWide)
                    .padding(.horizontal, TMSpacing.margin)
                }

                VStack(spacing: 0) {
                    ForEach(Array(stops.enumerated()), id: \.element.id) { index, place in
                        PlaceRow(place: place, number: index + 1)
                    }
                }
                .padding(.horizontal, TMSpacing.margin)

                Text("El orden va de la plaza a la parada más cercana que falte. Confirma horarios antes de salir.")
                    .tmMeta()
                    .foregroundStyle(.tmMuted)
                    .padding(.horizontal, TMSpacing.margin)
            }
            .padding(.vertical, 12)
        }
        .tmScreen()
        .tmInlineTitle(route.title)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                ShareLink(item: route.webURL, subject: Text(route.title)) { Image(systemName: "square.and.arrow.up") }
                    .accessibilityLabel("Compartir")
            }
        }
    }

    /// La ruta completa en Google Maps, desde la plaza (hasta 10 paradas: el límite de Google).
    private func routeURL(_ stops: [Place]) -> URL? {
        let coords = stops.prefix(10).map { "\($0.latitude),\($0.longitude)" }
        guard let destination = coords.last else { return nil }
        var components = URLComponents(string: "https://www.google.com/maps/dir/")!
        components.queryItems = [URLQueryItem(name: "api", value: "1"), URLQueryItem(name: "destination", value: destination)]
        let waypoints = coords.dropLast()
        if !waypoints.isEmpty { components.queryItems?.append(URLQueryItem(name: "waypoints", value: waypoints.joined(separator: "|"))) }
        return components.url
    }
}
