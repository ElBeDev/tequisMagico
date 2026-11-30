//
//  ViewsTripView.swift
//  Tequis Magico
//
//  "Mi viaje" de la web (/mi-viaje): lo que la persona guardó con el corazón, en el orden en que lo
//  guardó, en un mapa y con la ruta lista en Google Maps. Todo vive solo en el teléfono.
//

import SwiftUI
import SwiftData
import MapKit

struct TripView: View {
    @Environment(AppRouter.self) private var router
    @Query(filter: #Predicate<Place> { $0.isFavorite && $0.isActive }) private var savedPlacesQuery: [Place]
    @Query(filter: #Predicate<Event> { $0.isFavorite && $0.isActive }) private var savedEventsQuery: [Event]
    @State private var camera: MapCameraPosition = .region(TequisMap.town)
    @State private var confirmClear = false

    // En el orden en que se guardaron (así la ruta sigue ese orden).
    private var savedPlaces: [Place] {
        savedPlacesQuery.sorted { ($0.savedAt ?? .distantPast) < ($1.savedAt ?? .distantPast) }
    }

    private var savedEvents: [Event] {
        savedEventsQuery.sorted { $0.startDate < $1.startDate }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                if savedPlaces.isEmpty && savedEvents.isEmpty {
                    VStack(alignment: .leading, spacing: 0) {
                        TMPageHeader(title: "Mi viaje")
                        empty
                    }
                    .padding(.vertical, 12)
                } else {
                    VStack(alignment: .leading, spacing: TMSpacing.section) {
                        TMPageHeader(title: "Mi viaje", lead: "Lo que guardaste con el corazón, en un mapa y con la ruta lista.")
                        if !savedPlaces.isEmpty { places }
                        if !savedEvents.isEmpty { events }
                        Button("Vaciar Mi viaje", role: .destructive) { confirmClear = true }
                            .buttonStyle(.tmSecondary)
                            .padding(.horizontal, TMSpacing.margin)
                    }
                    .padding(.vertical, 12)
                }
            }
            .tmScreen()
            .tmRootTitle("Mi viaje")
            .tmDestinations()
            .confirmationDialog("¿Quitar todo lo que guardaste?", isPresented: $confirmClear, titleVisibility: .visible) {
                Button("Vaciar Mi viaje", role: .destructive) { clear() }
                Button("Cancelar", role: .cancel) {}
            }
        }
    }

    private var empty: some View {
        VStack(alignment: .leading, spacing: 20) {
            Image(systemName: "heart")
                .font(.system(size: 30, weight: .medium))
                .foregroundStyle(.tmInk)
                .frame(width: 80, height: 80)
                .background(.tmSage, in: Circle())
            Text("Todavía no guardas nada").tmHeading()
            Text("Toca el corazón en un lugar o un evento para armar tu viaje. Se guarda en tu teléfono, sin cuenta.")
                .tmLead()
                .fixedSize(horizontal: false, vertical: true)
            Button("Explorar lugares") { router.tab = .explore }
                .buttonStyle(.tmPrimary)
        }
        .padding(TMSpacing.margin)
        .padding(.top, 24)
    }

    private var places: some View {
        VStack(alignment: .leading, spacing: 20) {
            TMSectionTitle(savedPlaces.count == 1 ? "1 lugar" : "\(savedPlaces.count) lugares")
            PlacesMap(places: savedPlaces, numbered: true, camera: $camera)
                .frame(height: 320)
                .onAppear { camera = .region(TequisMap.region(fitting: savedPlaces)) }
                .onChange(of: savedPlaces.map(\.id)) { _, _ in
                    camera = .region(TequisMap.region(fitting: savedPlaces))
                }
            if let url = routeURL {
                Link(destination: url) {
                    Label(savedPlaces.count > 1 ? "Abrir la ruta en Google Maps" : "Cómo llegar en Google Maps", systemImage: "location.north.line")
                }
                .buttonStyle(.tmPrimaryWide)
                .padding(.horizontal, TMSpacing.margin)
                if savedPlaces.count > 10 {
                    Text("Google Maps acepta hasta 10 paradas: la ruta lleva las primeras 10 que guardaste.")
                        .tmMeta()
                        .foregroundStyle(.tmMuted)
                        .padding(.horizontal, TMSpacing.margin)
                }
            }
            VStack(spacing: 0) {
                ForEach(Array(savedPlaces.enumerated()), id: \.element.id) { index, place in
                    PlaceRow(place: place, number: index + 1)
                }
            }
            .padding(.horizontal, TMSpacing.margin)
        }
    }

    private var events: some View {
        VStack(alignment: .leading, spacing: 8) {
            TMSectionTitle("Eventos")
            VStack(spacing: 0) {
                ForEach(savedEvents) { EventRow(event: $0) }
            }
            .padding(.horizontal, TMSpacing.margin)
        }
    }

    /// Link de Google Maps con todas las paradas, desde donde esté la persona (`routeUrl` de la web).
    private var routeURL: URL? {
        let coords = savedPlaces.prefix(10).map { "\($0.latitude),\($0.longitude)" }
        guard let destination = coords.last else { return nil }
        var components = URLComponents(string: "https://www.google.com/maps/dir/")!
        components.queryItems = [URLQueryItem(name: "api", value: "1"), URLQueryItem(name: "destination", value: destination)]
        let waypoints = coords.dropLast()
        if !waypoints.isEmpty { components.queryItems?.append(URLQueryItem(name: "waypoints", value: waypoints.joined(separator: "|"))) }
        return components.url
    }

    private func clear() {
        for place in savedPlacesQuery { place.isFavorite = false; place.savedAt = nil }
        for event in savedEventsQuery { event.isFavorite = false; event.savedAt = nil }
    }
}
