//
//  ViewsHomeView.swift
//  Tequis Magico
//
//  La portada de tequismagico.com en el celular: foto grande con "Tequisquiapan" y la promesa que
//  cambia, las tres puertas (qué hacer, dónde comer, dónde dormir), qué hacer en Tequis, el destacado,
//  la agenda, el porqué del pueblo, rutas y guías. Textos y fotos vienen de la web (`/api/app`).
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(ContentStore.self) private var content
    @Environment(AppRouter.self) private var router
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<Place> { $0.isActive }) private var places: [Place]
    @Query(sort: \Event.startDate) private var events: [Event]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: TMSpacing.section) {
                    if let home = content.home {
                        HomeHero(home: home)
                        doors(home)
                        activities(home)
                    }
                    featured
                    agenda
                    if let home = content.home { why(home) }
                    routes
                    guides
                    Color.clear.frame(height: 8)
                }
            }
            .ignoresSafeArea(edges: .top)
            .refreshable {
                await SyncService.syncPlaces(into: modelContext)
                await SyncService.syncEvents(into: modelContext)
                await content.refresh()
            }
            .tmScreen()
            .toolbar(.hidden, for: .navigationBar)
            .tmDestinations()
        }
    }

    // MARK: - Puertas

    private func doors(_ home: HomeContent) -> some View {
        VStack(spacing: 8) {
            ForEach(home.doors, id: \.label) { door in
                let categories = door.categories.compactMap(PlaceCategory.init(dbValue:))
                let count = places.filter { categories.contains($0.category) }.count
                Button {
                    router.explore(categories.count == 1 ? categories[0] : nil)
                } label: {
                    ZStack(alignment: .bottomLeading) {
                        TMPhoto(url: door.photo?.url, label: nil, width: .card)
                        LinearGradient(colors: [.black.opacity(0.6), .clear], startPoint: .bottom, endPoint: .center)
                        HStack(alignment: .lastTextBaseline) {
                            Text(door.label)
                                .font(TMFont.serif(.title))
                                .foregroundStyle(.white)
                            Spacer()
                            Text("\(count) lugares")
                                .tmMeta()
                                .foregroundStyle(.white.opacity(0.85))
                        }
                        .padding(20)
                    }
                    .frame(height: 150)
                    .clipped()
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("\(door.label), \(count) lugares")
            }
        }
        .padding(.horizontal, TMSpacing.margin)
    }

    // MARK: - Qué hacer

    @ViewBuilder
    private func activities(_ home: HomeContent) -> some View {
        let shown = home.activities.filter { a in places.contains { $0.subcategory == a.subcategory } }
        if !shown.isEmpty {
            // Banda verde bosque, como en la web.
            VStack(alignment: .leading, spacing: 24) {
                Text(home.thingsToDo)
                    .tmHeading()
                    .foregroundStyle(.tmBg)
                    .padding(.horizontal, TMSpacing.margin)
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(alignment: .top, spacing: 16) {
                        ForEach(shown, id: \.title) { activity in
                            activityCard(activity)
                        }
                    }
                    .padding(.horizontal, TMSpacing.margin)
                    .scrollTargetLayout()
                }
                .scrollTargetBehavior(.viewAligned)
            }
            .padding(.vertical, 40)
            .background(.tmForest)
        }
    }

    private func activityCard(_ activity: HomeContent.Activity) -> some View {
        let matches = places.filter { $0.subcategory == activity.subcategory }
        return VStack(alignment: .leading, spacing: 14) {
            TMPhoto(url: activity.photo?.url, label: nil, width: .card)
                .frame(width: 260, height: 330)
                .clipShape(ArchShape())
            Text(activity.title)
                .tmTitle()
                .foregroundStyle(.tmBg)
            Text(activity.detail)
                .tmBody()
                .foregroundStyle(.tmBg.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)
            Group {
                if matches.count == 1, let only = matches.first {
                    NavigationLink(value: only) { Text(activity.cta) }
                } else {
                    Button(activity.cta) {
                        router.explore(matches.first?.category, subcategory: activity.subcategory)
                    }
                }
            }
            .font(TMFont.sans(.body, weight: .medium))
            .foregroundStyle(.tmBg)
            .underline()
        }
        .frame(width: 260, alignment: .leading)
    }

    // MARK: - Destacado

    /// Un destacado con información confirmada; cambia cada día (`pickFeatured` de la web).
    @ViewBuilder
    private var featured: some View {
        let pool = places.filter { $0.isFeatured && $0.contentVerified && $0.thumbnailURL != nil }
            .sorted { $0.id.uuidString < $1.id.uuidString }
        if !pool.isEmpty {
            let day = Int(Date().timeIntervalSince1970 / 86_400)
            let place = pool[day % pool.count]
            VStack(alignment: .leading, spacing: 20) {
                TMSectionTitle("Destacado")
                PlaceCard(place: place)
                    .padding(.horizontal, TMSpacing.margin)
            }
        }
    }

    // MARK: - Agenda

    @ViewBuilder
    private var agenda: some View {
        let current = events.filter { $0.isActive && !$0.isPast }
        if let first = current.first {
            VStack(alignment: .leading, spacing: 20) {
                TMSectionTitle("Fiestas y eventos") {
                    Button { router.tab = .events } label: { TMMoreLink(title: "Calendario completo") }
                }
                EventTile(event: first)
                    .padding(.horizontal, TMSpacing.margin)
                VStack(spacing: 0) {
                    ForEach(current.dropFirst().prefix(3)) { EventRow(event: $0) }
                }
                .padding(.horizontal, TMSpacing.margin)
            }
        }
    }

    // MARK: - Por qué Tequis

    private func why(_ home: HomeContent) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(home.whyTitle).tmHeading()
            Text(home.whyText).tmLead()
                .fixedSize(horizontal: false, vertical: true)
            Link(destination: URL(string: "https://tequismagico.com/por-que-tequis")!) {
                Text("Por qué venir a Tequis")
            }
            .buttonStyle(.tmSecondary)
            .padding(.top, 8)
        }
        .padding(.horizontal, TMSpacing.margin)
        .padding(.vertical, 40)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tmSurface)
    }

    // MARK: - Rutas y guías

    @ViewBuilder
    private var routes: some View {
        let withStops = content.routes.map { ($0, $0.stops(in: places)) }.filter { !$0.1.isEmpty }
        if !withStops.isEmpty {
            VStack(alignment: .leading, spacing: 20) {
                TMSectionTitle("Rutas") {
                    NavigationLink(value: AllRoutes()) { TMMoreLink(title: "Ver todas") }
                }
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(withStops, id: \.0.slug) { route, stops in
                            NavigationLink(value: route) {
                                StoryCard(image: stops.first?.thumbnailURL, title: route.title, kicker: "\(stops.count) paradas")
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, TMSpacing.margin)
                }
            }
        }
    }

    @ViewBuilder
    private var guides: some View {
        if !content.guides.isEmpty {
            VStack(alignment: .leading, spacing: 20) {
                TMSectionTitle("Guías") {
                    NavigationLink(value: AllGuides()) { TMMoreLink(title: "Ver todas") }
                }
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(content.guides) { guide in
                            NavigationLink(value: guide) {
                                StoryCard(image: guide.photo?.url, title: guide.title, kicker: "Guía")
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, TMSpacing.margin)
                }
            }
        }
    }
}

struct AllRoutes: Hashable {}
struct AllGuides: Hashable {}

// MARK: - Portada

/// Foto a lo ancho con "Tequisquiapan" en Gilda y la promesa que cambia cada pocos segundos, como el
/// Hero de la web. Con "Reducir movimiento" se queda en la primera foto.
private struct HomeHero: View {
    let home: HomeContent
    @State private var index = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        let slides = home.slides
        ZStack(alignment: .bottomLeading) {
            ForEach(Array(slides.enumerated()), id: \.offset) { i, slide in
                TMPhoto(url: slide.photo?.url, label: nil, width: .hero)
                    .opacity(i == index ? 1 : 0)
            }
            LinearGradient(colors: [.black.opacity(0.65), .black.opacity(0.1), .black.opacity(0.35)], startPoint: .bottom, endPoint: .top)
            VStack(alignment: .leading, spacing: 12) {
                Image("Globo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 44)
                    .padding(6)
                    .background(.tmBg, in: Circle())
                    .accessibilityLabel("Tequisquiapan Mágico")
                Spacer()
                if slides.indices.contains(index) {
                    Text("\(home.promisePrefix) \(slides[index].promise)")
                        .font(TMFont.sans(.body, weight: .medium))
                        .foregroundStyle(.white.opacity(0.9))
                        .id(index)
                        .transition(.opacity)
                }
                Text(home.title)
                    .font(.custom(TMFont.display, size: 54, relativeTo: .largeTitle))
                    .tracking(-1.2)
                    .foregroundStyle(.white)
                    .minimumScaleFactor(0.6)
                    .lineLimit(1)
                    .accessibilityAddTraits(.isHeader)
                Text(home.lead)
                    .font(TMFont.sans(.lead))
                    .foregroundStyle(.white.opacity(0.9))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, TMSpacing.margin)
            .padding(.top, 64)
            .padding(.bottom, 32)
        }
        .frame(height: 560)
        .frame(maxWidth: .infinity)
        .clipped()
        .accessibilityElement(children: .combine)
        .task {
            guard !reduceMotion, slides.count > 1 else { return }
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(6))
                withAnimation(.easeInOut(duration: 1.2)) { index = (index + 1) % slides.count }
            }
        }
    }
}

#Preview {
    HomeView()
        .modelContainer(for: [Place.self, Event.self], inMemory: true)
        .environment(ContentStore())
        .environment(AppRouter())
}
