//
//  ViewsComponents.swift
//  Tequis Magico
//
//  Las piezas de `web/components/Cards.tsx` en SwiftUI: tarjeta de lugar, renglón de índice, tarjeta
//  en arco (rutas y guías), renglón y mosaico de evento, el corazón de "Mi viaje" y el mapa.
//

import SwiftUI
import SwiftData
import MapKit

// MARK: - Destinos de navegación (los mismos en todas las pestañas)

extension View {
    /// Registra a dónde lleva cada `NavigationLink(value:)`: lugar, evento, guía, ruta o categoría.
    func tmDestinations() -> some View {
        navigationDestination(for: Place.self) { PlaceDetailView(place: $0) }
            .navigationDestination(for: Event.self) { EventDetailView(event: $0) }
            .navigationDestination(for: Guide.self) { GuideDetailView(guide: $0) }
            .navigationDestination(for: RouteDef.self) { RouteDetailView(route: $0) }
            .navigationDestination(for: PlaceCategory.self) { CategoryView(category: $0) }
            .navigationDestination(for: AllRoutes.self) { _ in RoutesListView() }
            .navigationDestination(for: AllGuides.self) { _ in GuidesListView() }
    }

    /// Fondo hueso de la web en toda la pantalla.
    func tmScreen() -> some View {
        // Sin `.toolbarBackground`: SwiftUI arma con eso una apariencia nueva de la barra y se pierde
        // la letra Gilda de los títulos (`TMAppearance`).
        background(Color.tmBg.ignoresSafeArea())
        #if DEBUG
            // Para revisar pantallas largas en capturas: `-anchor center|bottom`.
            .defaultScrollAnchor(DebugScroll.anchor)
        #endif
    }
}

#if DEBUG
enum DebugScroll {
    static var anchor: UnitPoint? {
        switch UserDefaults.standard.string(forKey: "anchor") {
        case "center": .center
        case "bottom": .bottom
        default: nil
        }
    }
}
#endif

// MARK: - Guardar en "Mi viaje"

/// El corazón de la web (`SaveButton`): círculo hueso sobre la foto. Guarda solo en el teléfono.
struct SaveButton: View {
    @Binding var isSaved: Bool
    @Binding var savedAt: Date?
    let name: String
    var full = false

    var body: some View {
        Button {
            withAnimation(.snappy) {
                isSaved.toggle()
                savedAt = isSaved ? Date() : nil
            }
        } label: {
            if full {
                Label(isSaved ? "Guardado en Mi viaje" : "Guardar en Mi viaje", systemImage: isSaved ? "heart.fill" : "heart")
            } else {
                Image(systemName: isSaved ? "heart.fill" : "heart")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.tmInk)
                    .frame(width: 44, height: 44)
                    .background(.tmBg, in: Circle())
                    .contentTransition(.symbolEffect(.replace))
            }
        }
        .buttonStyle(full ? AnyButtonStyle(.tmSecondary) : AnyButtonStyle(TMPlainButtonStyle()))
        .sensoryFeedback(.selection, trigger: isSaved)
        .accessibilityLabel(isSaved ? "Quitar \(name) de Mi viaje" : "Guardar \(name) en Mi viaje")
    }
}

/// Botón sin estilo que se atenúa al tocarlo.
struct TMPlainButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.opacity(configuration.isPressed ? 0.6 : 1)
    }
}

/// Para escoger estilo de botón en tiempo de ejecución.
struct AnyButtonStyle: ButtonStyle {
    private let make: (Configuration) -> AnyView
    init<S: ButtonStyle>(_ style: S) { make = { AnyView(style.makeBody(configuration: $0)) } }
    func makeBody(configuration: Configuration) -> some View { make(configuration) }
}

extension Place {
    var savedBinding: (Binding<Bool>, Binding<Date?>) {
        (Binding(get: { self.isFavorite }, set: { self.isFavorite = $0 }),
         Binding(get: { self.savedAt }, set: { self.savedAt = $0 }))
    }
}

extension Event {
    var savedBinding: (Binding<Bool>, Binding<Date?>) {
        (Binding(get: { self.isFavorite }, set: { self.isFavorite = $0 }),
         Binding(get: { self.savedAt }, set: { self.savedAt = $0 }))
    }
}

// MARK: - Tarjeta de lugar

/// Foto 4:3 con esquinas rectas y el tipo encima, nombre en Gilda, descripción y "categoría · precio".
struct PlaceCard: View {
    let place: Place
    var distanceKM: Double?

    var body: some View {
        let saved = place.savedBinding
        VStack(alignment: .leading, spacing: 0) {
            NavigationLink(value: place) {
                VStack(alignment: .leading, spacing: 0) {
                    TMPhoto(url: place.thumbnailURL, label: place.subcategory)
                        .aspectRatio(4 / 3, contentMode: .fit)
                        .overlay(alignment: .bottomLeading) {
                            if !place.subcategory.isEmpty {
                                Text(place.subcategory)
                                    .tmMeta()
                                    .foregroundStyle(.tmInk)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 5)
                                    .background(.tmBg, in: Capsule())
                                    .padding(12)
                            }
                        }
                    VStack(alignment: .leading, spacing: 8) {
                        Text(place.name)
                            .tmCardTitle()
                            .foregroundStyle(.tmInk)
                            .multilineTextAlignment(.leading)
                        if !place.shortDescription.isEmpty {
                            Text(place.shortDescription)
                                .tmBody()
                                .foregroundStyle(.tmMuted)
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                        }
                        Text(metaLine)
                            .tmMeta()
                            .foregroundStyle(.tmMuted)
                    }
                    .padding(.top, 14)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        }
        .overlay(alignment: .topTrailing) {
            SaveButton(isSaved: saved.0, savedAt: saved.1, name: place.name)
                .padding(12)
        }
        .accessibilityElement(children: .contain)
    }

    private var metaLine: String {
        var parts = [place.category.label, place.priceRange.rawValue]
        if let distanceKM { parts.append(String(format: "%.1f km", distanceKM)) }
        return parts.joined(separator: " · ")
    }
}

// MARK: - Renglón de índice (guías, rutas, mapa)

/// Miniatura en arco, nombre en Gilda, tipo y precio (`PlaceRow` de la web).
struct PlaceRow: View {
    let place: Place
    var number: Int?
    var showsSave = true

    var body: some View {
        HStack(spacing: 16) {
            NavigationLink(value: place) {
                HStack(spacing: 16) {
                    if let number {
                        Text("\(number)")
                            .font(TMFont.serif(.title))
                            .foregroundStyle(.tmMuted)
                            .frame(minWidth: 24)
                    }
                    TMPhoto(url: place.thumbnailURL, label: nil, width: .thumb)
                        .frame(width: 60, height: 76)
                        .clipShape(ArchShape())
                    VStack(alignment: .leading, spacing: 6) {
                        Text(place.name)
                            .tmCardTitle()
                            .foregroundStyle(.tmInk)
                            .multilineTextAlignment(.leading)
                        Text([place.subcategory, place.priceRange.rawValue].filter { !$0.isEmpty }.joined(separator: " · "))
                            .tmMeta()
                            .foregroundStyle(.tmMuted)
                    }
                    Spacer(minLength: 0)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            if showsSave {
                let saved = place.savedBinding
                SaveButton(isSaved: saved.0, savedAt: saved.1, name: place.name)
            }
        }
        .padding(.vertical, 10)
    }
}

// MARK: - Tarjeta en arco (rutas, guías)

/// Vertical, en arco de portal, con el título encima de la foto (`StoryCard` de la web).
struct StoryCard: View {
    let image: String?
    let title: String
    var kicker: String?
    var width: CGFloat = 250

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            TMPhoto(url: image, label: nil, width: .card)
            // Velo neutro solo bajo el texto.
            LinearGradient(colors: [.black.opacity(0.7), .clear], startPoint: .bottom, endPoint: .center)
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(TMFont.serif(.lead))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.leading)
                if let kicker {
                    Text(kicker).tmMeta().foregroundStyle(.white.opacity(0.85))
                }
            }
            .padding(20)
        }
        .frame(width: width, height: width * 4 / 3)
        .background(.tmStone)
        .clipShape(ArchShape())
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Eventos

/// Renglón de evento: la fecha grande a la izquierda, sin líneas (`EventCard` de la web).
struct EventRow: View {
    let event: Event

    var body: some View {
        NavigationLink(value: event) {
            HStack(alignment: .center, spacing: 16) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(EventDates.dayNumber(event.startDay))
                        .font(TMFont.serif(.title))
                        .foregroundStyle(.tmInk)
                    Text(EventDates.monthName(event.startDay))
                        .tmMeta()
                        .foregroundStyle(.tmMuted)
                }
                .frame(width: 64, alignment: .leading)

                VStack(alignment: .leading, spacing: 6) {
                    Text(event.title)
                        .tmCardTitle()
                        .foregroundStyle(.tmInk)
                        .multilineTextAlignment(.leading)
                    // La agenda ya agrupa por estado: aquí solo se marca lo que está pasando.
                    (Text(event.isHappening ? "Está pasando · " : "")
                        .foregroundStyle(Color.tmOk)
                     + Text(event.dateRangeText).foregroundStyle(.tmMuted))
                        .tmMeta()
                        .multilineTextAlignment(.leading)
                }
                Spacer(minLength: 0)
                TMPhoto(url: event.thumbnailURL, label: nil, width: .thumb)
                    .frame(width: 72, height: 54)
            }
            .padding(.vertical, 12)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

/// Evento con foto grande (el primero de la agenda en la portada, `EventTile`).
struct EventTile: View {
    let event: Event

    var body: some View {
        let saved = event.savedBinding
        NavigationLink(value: event) {
            VStack(alignment: .leading, spacing: 0) {
                TMPhoto(url: event.thumbnailURL, label: event.category)
                    .aspectRatio(16 / 11, contentMode: .fit)
                VStack(alignment: .leading, spacing: 8) {
                    (Text(event.isHappening ? "Está pasando" : event.category)
                        .foregroundStyle(event.isHappening ? Color.tmOk : Color.tmMuted)
                     + Text(" · \(event.dateRangeText)").foregroundStyle(.tmMuted))
                        .tmMeta()
                    Text(event.title)
                        .tmTitle()
                        .foregroundStyle(.tmInk)
                        .multilineTextAlignment(.leading)
                    if !event.shortDescription.isEmpty {
                        Text(event.shortDescription)
                            .tmBody()
                            .foregroundStyle(.tmMuted)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                    }
                }
                .padding(.top, 16)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .overlay(alignment: .topTrailing) {
            SaveButton(isSaved: saved.0, savedAt: saved.1, name: event.title).padding(12)
        }
    }
}

// MARK: - Abierto ahora

struct OpenNowLabel: View {
    let schedule: [String: String]?

    var body: some View {
        TimelineView(.periodic(from: .now, by: 60)) { context in
            if let state = Schedule.openState(schedule, now: context.date) {
                Text(state.label)
                    .font(TMFont.sans(.body, weight: .medium))
                    .foregroundStyle(state.isOpen ? Color.tmOk : Color.tmMuted)
            }
        }
    }
}

// MARK: - Fila de etiquetas que se acomodan solas

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        let frames = layout(width: width, subviews: subviews)
        let height = frames.map(\.maxY).max() ?? 0
        let usedWidth = frames.map(\.maxX).max() ?? 0
        return CGSize(width: proposal.width ?? usedWidth, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (frame, subview) in zip(layout(width: bounds.width, subviews: subviews), subviews) {
            subview.place(at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                          proposal: ProposedViewSize(width: frame.width, height: frame.height))
        }
    }

    private func layout(width maxWidth: CGFloat, subviews: Subviews) -> [CGRect] {
        var frames: [CGRect] = []
        var x: CGFloat = 0, y: CGFloat = 0, lineHeight: CGFloat = 0
        for subview in subviews {
            // Una etiqueta más ancha que la pantalla se parte en renglones en vez de salirse.
            var size = subview.sizeThatFits(.unspecified)
            if size.width > maxWidth {
                size = subview.sizeThatFits(ProposedViewSize(width: maxWidth, height: nil))
                size.width = min(size.width, maxWidth)
            }
            if x + size.width > maxWidth && x > 0 {
                x = 0
                y += lineHeight + spacing
                lineHeight = 0
            }
            frames.append(CGRect(origin: CGPoint(x: x, y: y), size: size))
            x += size.width + spacing
            lineHeight = max(lineHeight, size.height)
        }
        return frames
    }
}

/// Etiqueta redonda en `tmSurface` (servicios de un lugar).
struct TMTag: View {
    let text: String
    var body: some View {
        Text(text)
            .font(TMFont.sans(.small))
            .foregroundStyle(.tmInk)
            .padding(.horizontal, 14)
            .padding(.vertical, 7)
            .background(.tmSurface, in: Capsule())
    }
}

// MARK: - Mapa

/// Centro de Tequisquiapan y el encuadre del pueblo (como `townFocus` de la web: los viñedos de
/// Ezequiel Montes están a 20 km y, si entran al encuadre, el centro queda amontonado).
enum TequisMap {
    static let center = CLLocationCoordinate2D(latitude: 20.5213, longitude: -99.8936)
    static let town = MKCoordinateRegion(center: center, span: MKCoordinateSpan(latitudeDelta: 0.035, longitudeDelta: 0.035))

    static func region(fitting places: [Place]) -> MKCoordinateRegion {
        guard !places.isEmpty else { return town }
        if places.count >= 12 { return town }
        let lats = places.map(\.latitude), lngs = places.map(\.longitude)
        let center = CLLocationCoordinate2D(latitude: (lats.min()! + lats.max()!) / 2, longitude: (lngs.min()! + lngs.max()!) / 2)
        let span = MKCoordinateSpan(latitudeDelta: max((lats.max()! - lats.min()!) * 1.5, 0.012),
                                    longitudeDelta: max((lngs.max()! - lngs.min()!) * 1.5, 0.012))
        return MKCoordinateRegion(center: center, span: span)
    }
}

/// Mapa con un punto verde por lugar (el color de la web) y, al tocar uno, su renglón abajo.
struct PlacesMap: View {
    let places: [Place]
    var numbered = false
    var showsUser = false
    @Binding var camera: MapCameraPosition
    @State private var selected: Place?

    var body: some View {
        Map(position: $camera) {
            if showsUser { UserAnnotation() }
            ForEach(Array(places.enumerated()), id: \.element.id) { index, place in
                Annotation(place.name, coordinate: place.coordinate, anchor: .center) {
                    pin(for: place, number: numbered ? index + 1 : nil)
                        .onTapGesture { withAnimation(.snappy) { selected = place } }
                }
                .annotationTitles(selected?.id == place.id ? .visible : .hidden)
            }
        }
        .mapStyle(.standard(emphasis: .muted, pointsOfInterest: .excludingAll))
        .mapControls { MapCompass() }
        .overlay(alignment: .bottom) {
            if let selected {
                HStack(spacing: 0) {
                    PlaceRow(place: selected)
                    Button {
                        withAnimation(.snappy) { self.selected = nil }
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.tmMuted)
                            .frame(width: 36, height: 44)
                    }
                    .accessibilityLabel("Cerrar")
                }
                .padding(.horizontal, 16)
                .background(.tmBg)
                // La ventana del mapa flota: es de lo poco que lleva sombra (igual que en la web).
                .shadow(color: .black.opacity(0.18), radius: 16, y: 6)
                .padding(16)
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .onChange(of: places.map(\.id)) { _, ids in
            if let selected, !ids.contains(selected.id) { self.selected = nil }
        }
    }

    @ViewBuilder
    private func pin(for place: Place, number: Int?) -> some View {
        let isSelected = selected?.id == place.id
        ZStack {
            Circle()
                .fill(isSelected ? Color.tmInk : Color.tmGreen)
                .frame(width: number != nil ? 26 : (isSelected ? 22 : 16), height: number != nil ? 26 : (isSelected ? 22 : 16))
            Circle()
                .strokeBorder(Color.tmBg, lineWidth: 2)
                .frame(width: number != nil ? 26 : (isSelected ? 22 : 16), height: number != nil ? 26 : (isSelected ? 22 : 16))
            if let number {
                Text("\(number)")
                    .font(TMFont.sans(.small, weight: .semibold))
                    .foregroundStyle(.tmBg)
            }
        }
        .frame(width: 44, height: 44)
        .contentShape(Circle())
        .accessibilityLabel(place.name)
        .accessibilityAddTraits(.isButton)
    }
}
