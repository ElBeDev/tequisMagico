//
//  ViewsGuidesView.swift
//  Tequis Magico
//
//  Las guías de la web (/guias), con el mismo texto: vienen de web/lib/guides.ts por `/api/app`.
//  Los links de los párrafos (`[texto](/lugar/…)`) abren la ficha dentro de la app (ver
//  `ContentView.handle`); los que la app no tiene van a la web.
//

import SwiftUI
import SwiftData

struct GuidesListView: View {
    @Environment(ContentStore.self) private var content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                TMPageHeader(title: "Guías", lead: "Itinerarios y consejos para planear el viaje, escritos con fuentes.")
                LazyVStack(alignment: .leading, spacing: 36) {
                    ForEach(content.guides) { guide in
                        NavigationLink(value: guide) {
                            VStack(alignment: .leading, spacing: 12) {
                                TMPhoto(url: guide.photo?.url, label: nil, width: .card)
                                    .aspectRatio(4 / 3, contentMode: .fit)
                                Text(guide.title).tmCardTitle().foregroundStyle(.tmInk)
                                Text(guide.subtitle).tmMeta().foregroundStyle(.tmMuted)
                            }
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, TMSpacing.margin)
            }
            .padding(.vertical, 12)
        }
        .tmScreen()
        .tmInlineTitle("Guías")
    }
}

struct GuideDetailView: View {
    let guide: Guide
    @Query(filter: #Predicate<Place> { $0.isActive }) private var places: [Place]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 14) {
                    Text("Guía · actualizada en \(guide.updated)")
                        .tmMeta()
                        .foregroundStyle(.tmMuted)
                    Text(guide.heroTitle)
                        .tmDisplay()
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityAddTraits(.isHeader)
                    Text(guide.lead)
                        .tmLead()
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal, TMSpacing.margin)
                .padding(.top, 8)
                .padding(.bottom, 28)

                TMPhoto(url: guide.photo?.url, label: nil, width: .hero)
                    .aspectRatio(4 / 3, contentMode: .fit)
                    .accessibilityLabel(guide.photoAlt)

                VStack(alignment: .leading, spacing: 18) {
                    ForEach(guide.intro, id: \.self) { GuideParagraph(text: $0) }
                }
                .padding(.horizontal, TMSpacing.margin)
                .padding(.top, 32)

                ForEach(guide.sections) { section in
                    sectionView(section)
                        .padding(.top, TMSpacing.section)
                }

                if !guide.sources.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Fuentes").font(TMFont.serif(.lead))
                        ForEach(guide.sources, id: \.url) { source in
                            if let url = URL(string: source.url) {
                                Link(destination: url) {
                                    Text(source.label)
                                        .tmMeta()
                                        .underline()
                                        .foregroundStyle(.tmMuted)
                                        .multilineTextAlignment(.leading)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, TMSpacing.margin)
                    .padding(.top, TMSpacing.section)
                }
                if let photo = guide.photo {
                    Text("Foto: \(photo.author) · \(photo.license)")
                        .tmMeta()
                        .foregroundStyle(.tmMuted)
                        .padding(.horizontal, TMSpacing.margin)
                        .padding(.top, 20)
                }
            }
            .padding(.bottom, 40)
        }
        .tmScreen()
        .tmInlineTitle(guide.title)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                ShareLink(item: guide.webURL, subject: Text(guide.title), message: Text(guide.lead)) {
                    Image(systemName: "square.and.arrow.up")
                }
                .accessibilityLabel("Compartir")
            }
        }
    }

    private func sectionView(_ section: Guide.Section) -> some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(section.title)
                .tmHeading()
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, TMSpacing.margin)
                .accessibilityAddTraits(.isHeader)
            if let photo = section.photo {
                TMPhoto(url: photo.url, label: nil, width: .hero)
                    .aspectRatio(3 / 4, contentMode: .fit)
                    .clipShape(ArchShape())
                    .padding(.horizontal, TMSpacing.margin + 24)
                    .accessibilityLabel(section.photoAlt ?? photo.title)
            }
            VStack(alignment: .leading, spacing: 16) {
                ForEach(section.paragraphs, id: \.self) { GuideParagraph(text: $0) }
            }
            .padding(.horizontal, TMSpacing.margin)
            if let tip = section.tip {
                Text(tip)
                    .tmBody()
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.tmSurface)
                    .padding(.horizontal, TMSpacing.margin)
            }
            let named = section.places.compactMap { name in places.first { $0.name == name } }
            if !named.isEmpty {
                VStack(spacing: 0) {
                    ForEach(named) { PlaceRow(place: $0) }
                }
                .padding(.horizontal, TMSpacing.margin)
            }
        }
    }
}

/// Párrafo de guía con links al estilo Markdown, `[texto](/ruta)`, subrayados en tinta.
struct GuideParagraph: View {
    let text: String

    var body: some View {
        Text(attributed)
            .tmBody()
            .tint(.tmInk)
            .fixedSize(horizontal: false, vertical: true)
    }

    private var attributed: AttributedString {
        let options = AttributedString.MarkdownParsingOptions(interpretedSyntax: .inlineOnlyPreservingWhitespace)
        guard var result = try? AttributedString(markdown: text, options: options) else { return AttributedString(text) }
        for run in result.runs where run.link != nil {
            result[run.range].underlineStyle = .single
        }
        return result
    }
}
