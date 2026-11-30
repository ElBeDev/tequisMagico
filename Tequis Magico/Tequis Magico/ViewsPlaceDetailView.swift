//
//  PlaceDetailView.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//
//  La ficha de la web (`web/app/[lang]/lugar/[slug]/page.tsx`): nombre en grande, tipo, precio,
//  "Verificado" y "Abierto ahora", fotos, descripción, servicios, horario, contacto, mapa, aviso de
//  datos sin confirmar y "Cerca de aquí".
//

import SwiftUI
import SwiftData
import MapKit

struct PlaceDetailView: View {
    @Bindable var place: Place
    @Query(filter: #Predicate<Place> { $0.isActive }) private var allPlaces: [Place]
    @State private var showingMapsChoice = false
    @State private var previewImage: UIImage?
    @State private var photoIndex = 0

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                header
                    .padding(.horizontal, TMSpacing.margin)
                    .padding(.top, 8)
                    .padding(.bottom, 28)

                gallery

                VStack(alignment: .leading, spacing: 44) {
                    description
                    if place.category == .hospedaje && !place.bookingPlatforms.isEmpty { bookingCard }
                    contactCard
                    if !place.contentVerified { unverifiedNote }
                    amenities
                    hours
                    location
                    if !place.tags.isEmpty {
                        Text(place.tags.map { "#\($0)" }.joined(separator: "  "))
                            .tmMeta()
                            .foregroundStyle(.tmMuted)
                    }
                }
                .padding(.horizontal, TMSpacing.margin)
                .padding(.top, 32)

                nearby
                    .padding(.top, TMSpacing.section)
                    .padding(.bottom, 32)
            }
        }
        .tmScreen()
        .tmInlineTitle(place.name)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                ShareLink(
                    item: place.webURL,
                    subject: Text(place.name),
                    message: Text(place.shortDescription),
                    preview: SharePreview(place.name, image: sharePreviewImage)
                ) {
                    Image(systemName: "square.and.arrow.up")
                }
                .accessibilityLabel("Compartir")
            }
        }
        .task(id: place.thumbnailURL) {
            guard let thumbnailURL = place.thumbnailURL else { return }
            previewImage = await ImageCache.shared.load(thumbnailURL, width: .thumb)
        }
    }

    // MARK: - Encabezado

    private var header: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text([place.category.label, place.subcategory].filter { !$0.isEmpty }.joined(separator: " · "))
                .tmMeta()
                .foregroundStyle(.tmMuted)
            Text(place.name)
                .tmDisplay()
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            FlowLayout(spacing: 10) {
                Text(place.priceText)
                    .font(TMFont.sans(.body))
                    .foregroundStyle(.tmMuted)
                if place.isVerified {
                    Label("Verificado", systemImage: "checkmark.seal.fill")
                        .font(TMFont.sans(.body, weight: .medium))
                        .foregroundStyle(.tmInk)
                }
                OpenNowLabel(schedule: place.schedule)
            }
            let saved = place.savedBinding
            SaveButton(isSaved: saved.0, savedAt: saved.1, name: place.name, full: true)
                .padding(.top, 4)
        }
    }

    // MARK: - Fotos

    @ViewBuilder
    private var gallery: some View {
        let photos = place.photos
        if photos.count > 1 {
            TabView(selection: $photoIndex) {
                ForEach(Array(photos.enumerated()), id: \.offset) { index, url in
                    TMPhoto(url: url, label: place.subcategory, width: .hero).tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .aspectRatio(4 / 3, contentMode: .fit)
            .accessibilityLabel("Fotos de \(place.name), \(photos.count) en total")
        } else {
            TMPhoto(url: photos.first, label: place.subcategory, width: .hero)
                .aspectRatio(4 / 3, contentMode: .fit)
        }
    }

    // MARK: - Descripción

    @ViewBuilder
    private var description: some View {
        VStack(alignment: .leading, spacing: 18) {
            if !place.shortDescription.isEmpty {
                Text(place.shortDescription)
                    .tmTitle()
                    .foregroundStyle(.tmInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !place.fullDescription.isEmpty, place.fullDescription != place.shortDescription {
                Text(place.fullDescription)
                    .tmBody()
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    // MARK: - Reservar (hospedaje), como el bloque "Reserva tu estancia" de la web

    /// Orden de la web (web/lib/go.ts): la de más comisión esperada primero.
    private static let platformOrder = ["booking", "expedia", "hotelscom", "vrbo", "agoda", "tripcom", "despegar", "airbnb"]
    private static let platformLabels = [
        "booking": "Booking.com", "expedia": "Expedia", "hotelscom": "Hotels.com", "vrbo": "Vrbo",
        "agoda": "Agoda", "tripcom": "Trip.com", "despegar": "Despegar", "airbnb": "Airbnb",
    ]

    /// tequismagico.com/go/<id>/<plataforma>: el panel registra el clic y redirige a la plataforma, con
    /// afiliado si lo hay. `p=app` hace que pase por una página intermedia para que el clic llegue con
    /// página de origen (CJ reporta los que llegan sin ella: docs/negocio/afiliados/booking.md).
    private func goURL(_ platform: String) -> URL? {
        URL(string: "https://tequismagico.com/go/\(place.id.uuidString.lowercased())/\(platform)?src=app:ficha&lang=es&p=app")
    }

    private var bookingCard: some View {
        let platforms = place.bookingPlatforms.sorted {
            (Self.platformOrder.firstIndex(of: $0) ?? 99) < (Self.platformOrder.firstIndex(of: $1) ?? 99)
        }
        return VStack(alignment: .leading, spacing: 14) {
            Text("Reserva tu estancia").tmLead()
            ForEach(Array(platforms.enumerated()), id: \.element) { index, platform in
                if let url = goURL(platform) {
                    Link(destination: url) {
                        Text("Ver en \(Self.platformLabels[platform] ?? platform)")
                    }
                    .buttonStyle(index == 0 ? AnyButtonStyle(.tmPrimaryWide) : AnyButtonStyle(.tmSecondaryWide))
                }
            }
            if place.whatsappNumber != nil || place.phoneNumber != nil {
                Text("O pregúntale directo al hotel: puede tener mejor precio.")
                    .tmBody()
                    .foregroundStyle(.tmMuted)
            }
            Text("Algunos enlaces son de afiliado: si reservas, podemos recibir una comisión sin costo extra para ti.")
                .tmMeta()
                .foregroundStyle(.tmMuted)
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tmSurface)
    }

    // MARK: - Contacto (la caja gris de la web)

    private var contactCard: some View {
        VStack(alignment: .leading, spacing: 18) {
            if !place.address.isEmpty {
                contactRow("mappin.and.ellipse", place.fullAddress)
            }
            if let phone = place.phoneNumber, let url = URL(string: "tel:\(phone.filter { $0.isNumber || $0 == "+" })") {
                Link(destination: url) { contactRow("phone", phone, link: true) }
            }
            if let whatsapp = place.whatsappNumber, let url = whatsappURL(whatsapp) {
                Link(destination: url) { contactRow("message", "WhatsApp", link: true) }
            }
            if let website = place.website, let url = URL(string: website), url.scheme?.hasPrefix("http") == true {
                Link(destination: url) { contactRow("globe", displayHost(website), link: true) }
            }
            if let instagram = place.instagramURL, let url = URL(string: instagram) {
                Link(destination: url) { contactRow("camera", instagramHandle(instagram), link: true) }
            }
            if let facebook = place.facebookURL, let url = URL(string: facebook) {
                Link(destination: url) { contactRow("person.2", "Facebook", link: true) }
            }
            if let email = place.email, let url = URL(string: "mailto:\(email)") {
                Link(destination: url) { contactRow("envelope", email, link: true) }
            }
            Button {
                if MapsOpener.isGoogleMapsInstalled() {
                    showingMapsChoice = true
                } else {
                    MapsOpener.openAppleMaps(coordinate: place.coordinate, name: place.name)
                }
            } label: {
                Label("Cómo llegar", systemImage: "location.north.line")
            }
            .buttonStyle(.tmPrimaryWide)
            .padding(.top, 6)
            .confirmationDialog("Abrir indicaciones en…", isPresented: $showingMapsChoice, titleVisibility: .visible) {
                Button("Apple Maps") { MapsOpener.openAppleMaps(coordinate: place.coordinate, name: place.name) }
                Button("Google Maps") { MapsOpener.openGoogleMaps(coordinate: place.coordinate, name: place.name) }
                Button("Cancelar", role: .cancel) {}
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tmSurface)
    }

    private func contactRow(_ icon: String, _ text: String, link: Bool = false) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 15, weight: .medium))
                .frame(width: 20)
                .foregroundStyle(.tmInk)
            Text(text)
                .tmBody()
                .foregroundStyle(.tmInk)
                .underline(link)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .contentShape(Rectangle())
    }

    private var unverifiedNote: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "info.circle")
            Text("Todavía no confirmamos el teléfono y el horario de este lugar con el negocio. Llama antes de ir.")
                .tmBody()
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.tmOchre.opacity(0.4))
    }

    // MARK: - Servicios y horario

    @ViewBuilder
    private var amenities: some View {
        if !place.amenities.isEmpty {
            VStack(alignment: .leading, spacing: 14) {
                Text("Servicios").font(TMFont.serif(.lead))
                FlowLayout(spacing: 8) {
                    ForEach(place.amenities, id: \.self) { TMTag(text: $0) }
                }
            }
        }
    }

    @ViewBuilder
    private var hours: some View {
        let entries = Schedule.entries(place.schedule)
        if !entries.isEmpty {
            VStack(alignment: .leading, spacing: 10) {
                Text("Horarios").font(TMFont.serif(.lead))
                VStack(spacing: 8) {
                    ForEach(entries, id: \.day) { entry in
                        HStack(alignment: .firstTextBaseline) {
                            Text(entry.day).font(TMFont.sans(.body, weight: .medium))
                            Spacer(minLength: 16)
                            Text(entry.hours)
                                .tmBody()
                                .foregroundStyle(.tmMuted)
                                .multilineTextAlignment(.trailing)
                        }
                    }
                }
            }
        }
    }

    // MARK: - Ubicación

    private var location: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Ubicación").font(TMFont.serif(.lead))
            Map(initialPosition: .region(MKCoordinateRegion(
                center: place.coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.006, longitudeDelta: 0.006)
            ))) {
                Annotation(place.name, coordinate: place.coordinate) {
                    Circle()
                        .fill(Color.tmGreen)
                        .frame(width: 20, height: 20)
                        .overlay(Circle().strokeBorder(Color.tmBg, lineWidth: 2))
                }
            }
            .mapStyle(.standard(emphasis: .muted, pointsOfInterest: .excludingAll))
            .frame(height: 240)
            .allowsHitTesting(false)
            .accessibilityLabel("Mapa con la ubicación de \(place.name)")
        }
    }

    // MARK: - Cerca de aquí

    @ViewBuilder
    private var nearby: some View {
        let here = CLLocation(latitude: place.latitude, longitude: place.longitude)
        let closest = allPlaces
            .filter { $0.id != place.id }
            .map { ($0, here.distance(from: CLLocation(latitude: $0.latitude, longitude: $0.longitude))) }
            .sorted { $0.1 < $1.1 }
            .prefix(3)
            .map(\.0)
        if !closest.isEmpty {
            VStack(alignment: .leading, spacing: 24) {
                TMSectionTitle("Cerca de aquí")
                LazyVStack(spacing: 40) {
                    ForEach(closest) { PlaceCard(place: $0) }
                }
                .padding(.horizontal, TMSpacing.margin)
            }
        }
    }

    // MARK: - Ayudas

    /// Como `whatsappLink` de la web: a un número de 10 dígitos le agrega el 52 de México.
    private func whatsappURL(_ number: String) -> URL? {
        let digits = number.filter(\.isNumber)
        return URL(string: "https://wa.me/\(digits.count == 10 ? "52\(digits)" : digits)")
    }

    private func displayHost(_ website: String) -> String {
        var text = website
        for prefix in ["https://", "http://", "www."] where text.hasPrefix(prefix) { text.removeFirst(prefix.count) }
        if text.hasSuffix("/") { text.removeLast() }
        return text
    }

    private func instagramHandle(_ url: String) -> String {
        let parts = (URL(string: url)?.pathComponents ?? []).filter { $0 != "/" }
        return parts.first.map { "@\($0)" } ?? "Instagram"
    }

    /// La foto real una vez que `ImageCache` la tiene lista; mientras tanto, el logo — así
    /// `SharePreview` siempre recibe el mismo tipo (`Image`) sin importar si la descarga ya terminó.
    private var sharePreviewImage: Image {
        if let previewImage { return Image(uiImage: previewImage) }
        return Image("Globo")
    }
}

#Preview {
    NavigationStack {
        PlaceDetailView(place: .sample)
    }
    .modelContainer(for: [Place.self, Event.self], inMemory: true)
}
