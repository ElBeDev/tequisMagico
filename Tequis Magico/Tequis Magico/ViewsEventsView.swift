//
//  EventsView.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//
//  La agenda de la web (/eventos): lo que está pasando, lo que viene y, abajo, lo que ya pasó.
//

import SwiftUI
import SwiftData
import MapKit

struct EventsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<Event> { $0.isActive }, sort: \Event.startDate) private var events: [Event]
    @State private var showsPast = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 40) {
                    TMPageHeader(title: "Eventos", lead: "Fiestas patronales, ferias y celebraciones de Tequisquiapan. Las fechas las confirma cada organizador: revísalas antes de viajar.")

                    let happening = events.filter(\.isHappening)
                    let upcoming = events.filter(\.isUpcoming)
                    let past = events.filter(\.isPast).reversed()

                    if happening.isEmpty && upcoming.isEmpty {
                        Text("No hay eventos próximos por ahora.")
                            .tmBody()
                            .foregroundStyle(.tmMuted)
                            .padding(.horizontal, TMSpacing.margin)
                    }
                    section("Está pasando", happening)
                    section("Próximamente", upcoming)

                    if !past.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Button {
                                withAnimation(.snappy) { showsPast.toggle() }
                            } label: {
                                Label(showsPast ? "Ocultar los que ya pasaron" : "Ver los que ya pasaron (\(past.count))",
                                      systemImage: showsPast ? "chevron.up" : "chevron.down")
                            }
                            .buttonStyle(.tmSecondary)
                            .padding(.horizontal, TMSpacing.margin)
                            if showsPast {
                                VStack(spacing: 0) {
                                    ForEach(Array(past)) { EventRow(event: $0) }
                                }
                                .padding(.horizontal, TMSpacing.margin)
                            }
                        }
                    }
                }
                .padding(.vertical, 12)
            }
            .refreshable {
                await SyncService.syncEvents(into: modelContext)
            }
            .tmScreen()
            .tmRootTitle("Eventos")
            .tmDestinations()
        }
    }

    @ViewBuilder
    private func section(_ title: String, _ list: [Event]) -> some View {
        if !list.isEmpty {
            VStack(alignment: .leading, spacing: 8) {
                TMSectionTitle(title)
                VStack(spacing: 0) {
                    ForEach(list) { EventRow(event: $0) }
                }
                .padding(.horizontal, TMSpacing.margin)
            }
        }
    }
}

// MARK: - Ficha de evento

struct EventDetailView: View {
    @Bindable var event: Event
    @State private var showingMapsChoice = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 14) {
                    (Text(event.status.label).foregroundStyle(event.isHappening ? Color.tmOk : Color.tmMuted)
                     + Text(" · \(event.category)").foregroundStyle(.tmMuted))
                        .tmMeta()
                    Text(event.title)
                        .tmDisplay()
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityAddTraits(.isHeader)
                    Text(event.dateRangeText)
                        .tmLead()
                    let saved = event.savedBinding
                    SaveButton(isSaved: saved.0, savedAt: saved.1, name: event.title, full: true)
                        .padding(.top, 4)
                }
                .padding(.horizontal, TMSpacing.margin)
                .padding(.top, 8)
                .padding(.bottom, 28)

                TMPhoto(url: event.thumbnailURL, label: event.category, width: .hero)
                    .aspectRatio(4 / 3, contentMode: .fit)

                VStack(alignment: .leading, spacing: 40) {
                    VStack(alignment: .leading, spacing: 18) {
                        if !event.shortDescription.isEmpty {
                            Text(event.shortDescription)
                                .tmTitle()
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        if !event.fullDescription.isEmpty, event.fullDescription != event.shortDescription {
                            Text(event.fullDescription)
                                .tmBody()
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    details
                    if let coordinate = event.coordinate {
                        Map(initialPosition: .region(MKCoordinateRegion(center: coordinate, span: MKCoordinateSpan(latitudeDelta: 0.008, longitudeDelta: 0.008)))) {
                            Annotation(event.locationName ?? event.title, coordinate: coordinate) {
                                Circle()
                                    .fill(Color.tmGreen)
                                    .frame(width: 20, height: 20)
                                    .overlay(Circle().strokeBorder(Color.tmBg, lineWidth: 2))
                            }
                        }
                        .mapStyle(.standard(emphasis: .muted, pointsOfInterest: .excludingAll))
                        .frame(height: 220)
                        .allowsHitTesting(false)
                        .accessibilityLabel("Mapa del lugar del evento")
                    }
                }
                .padding(.horizontal, TMSpacing.margin)
                .padding(.vertical, 32)
            }
        }
        .tmScreen()
        .tmInlineTitle(event.title)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                ShareLink(item: event.webURL, subject: Text(event.title), message: Text(event.dateRangeText)) {
                    Image(systemName: "square.and.arrow.up")
                }
                .accessibilityLabel("Compartir")
            }
        }
    }

    private var details: some View {
        VStack(alignment: .leading, spacing: 16) {
            if let location = event.locationName ?? event.address {
                row("mappin.and.ellipse", [location, event.locationName != nil ? event.address : nil].compactMap { $0 }.joined(separator: "\n"))
            }
            row("ticket", event.isFree ? "Entrada libre" : (event.ticketPrice ?? "Con costo"))
            if event.requiresReservation {
                row("calendar.badge.checkmark", "Requiere reservación")
            }
            if let organizer = event.organizerName {
                row("person", "Organiza: \(organizer)")
            }
            if let ticketURL = event.ticketURL, let url = URL(string: ticketURL) {
                Link(destination: url) { Label("Boletos e información", systemImage: "arrow.up.right") }
                    .buttonStyle(.tmSecondaryWide)
            }
            if let coordinate = event.coordinate {
                Button {
                    if MapsOpener.isGoogleMapsInstalled() {
                        showingMapsChoice = true
                    } else {
                        MapsOpener.openAppleMaps(coordinate: coordinate, name: event.locationName ?? event.title)
                    }
                } label: {
                    Label("Cómo llegar", systemImage: "location.north.line")
                }
                .buttonStyle(.tmPrimaryWide)
                .confirmationDialog("Abrir indicaciones en…", isPresented: $showingMapsChoice, titleVisibility: .visible) {
                    Button("Apple Maps") { MapsOpener.openAppleMaps(coordinate: coordinate, name: event.locationName ?? event.title) }
                    Button("Google Maps") { MapsOpener.openGoogleMaps(coordinate: coordinate, name: event.locationName ?? event.title) }
                    Button("Cancelar", role: .cancel) {}
                }
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tmSurface)
    }

    private func row(_ icon: String, _ text: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Image(systemName: icon).frame(width: 20)
            Text(text).tmBody().fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
    }
}

#Preview {
    EventsView()
        .modelContainer(for: [Event.self, Place.self], inMemory: true)
}
