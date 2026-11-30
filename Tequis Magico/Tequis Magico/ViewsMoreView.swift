//
//  ViewsMoreView.swift
//  Tequis Magico
//
//  Lo que en la web está en el menú y el pie: guías, rutas, por qué Tequis, guía práctica, aviso de
//  privacidad, términos, créditos de fotos y contacto. Sin cuentas ni estadísticas: la app no las tiene.
//

import SwiftUI

struct MoreView: View {
    @Environment(ContentStore.self) private var content

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 36) {
                    TMPageHeader(title: "Más")
                    group("Planea tu viaje") {
                        NavigationLink(value: AllGuides()) { row("Guías", detail: "\(content.guides.count) itinerarios y consejos") }
                        NavigationLink(value: AllRoutes()) { row("Rutas", detail: "Recorridos con paradas en orden") }
                        Link(destination: URL(string: "https://tequismagico.com/guia-practica")!) {
                            row("Guía práctica", detail: "Cómo llegar, clima y el año mes por mes", external: true)
                        }
                        Link(destination: URL(string: "https://tequismagico.com/por-que-tequis")!) {
                            row("¿Por qué Tequis?", detail: "Historia, cestería, queso y vino", external: true)
                        }
                    }

                    group("Tequisquiapan Mágico") {
                        Link(destination: URL(string: "https://tequismagico.com")!) {
                            row("tequismagico.com", detail: "La misma información, en la web", external: true)
                        }
                        // Las mismas cuentas que el pie de la web (`SITE_SOCIAL` en web/lib/data.ts). El
                        // enlace de Instagram abre su app si está instalada.
                        Link(destination: URL(string: "https://www.instagram.com/tequismagicomx/")!) {
                            row("Instagram", detail: "@tequismagicomx", external: true)
                        }
                        Link(destination: URL(string: "https://www.facebook.com/tequismagicomx")!) {
                            row("Facebook", detail: "Tequis Mágico", external: true)
                        }
                        Link(destination: URL(string: "mailto:hola@tequismagico.com")!) {
                            row("Escríbenos", detail: "hola@tequismagico.com · dudas, correcciones o tu negocio", external: true)
                        }
                    }

                    group("Legal") {
                        NavigationLink { LegalPrivacyView() } label: { row("Aviso de privacidad") }
                        NavigationLink { LegalTermsView() } label: { row("Términos de uso") }
                        NavigationLink { PhotoCreditsView() } label: { row("Créditos de fotos") }
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Image("Globo")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 56)
                            .accessibilityHidden(true)
                        Text("Tequisquiapan Mágico").font(TMFont.serif(.lead))
                        Text("Versión \(appVersion)")
                            .tmMeta()
                            .foregroundStyle(.tmMuted)
                    }
                    .padding(.horizontal, TMSpacing.margin)
                }
                .padding(.vertical, 12)
            }
            .tmScreen()
            .tmRootTitle("Más")
            .tmDestinations()
        }
    }

    private var appVersion: String {
        let info = Bundle.main.infoDictionary
        let version = info?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = info?["CFBundleVersion"] as? String ?? "1"
        return "\(version) (\(build))"
    }

    private func group<Content: View>(_ title: String, @ViewBuilder _ content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .tmMeta()
                .foregroundStyle(.tmMuted)
                .padding(.horizontal, TMSpacing.margin)
            VStack(spacing: 2) {
                content()
            }
            .buttonStyle(.plain)
        }
    }

    private func row(_ title: String, detail: String? = nil, external: Bool = false) -> some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(TMFont.serif(.lead)).foregroundStyle(.tmInk)
                if let detail {
                    Text(detail).tmMeta().foregroundStyle(.tmMuted)
                }
            }
            Spacer(minLength: 0)
            Image(systemName: external ? "arrow.up.right" : "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.tmMuted)
        }
        .padding(.horizontal, TMSpacing.margin)
        .padding(.vertical, 16)
        .background(.tmSurface)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
        .accessibilityHint(external ? "Se abre en Safari" : "")
    }
}

// MARK: - Créditos de fotos

/// Autor y licencia de cada foto de Commons, la misma lista que /creditos de la web (viene de
/// web/lib/photos.ts por `/api/app`).
struct PhotoCreditsView: View {
    @Environment(ContentStore.self) private var content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Las fotos vienen de Wikimedia Commons bajo licencias Creative Commons que piden dar crédito a su autor. Algunas fotos de lugares son representativas de su categoría, y las de algunos negocios vienen de su propia web o de sus cuentas oficiales.")
                    .tmBody()
                    .foregroundStyle(.tmMuted)
                    .fixedSize(horizontal: false, vertical: true)
                LazyVStack(alignment: .leading, spacing: 20) {
                    ForEach(content.credits) { credit in
                        VStack(alignment: .leading, spacing: 4) {
                            if let url = URL(string: credit.page) {
                                Link(destination: url) {
                                    Text(credit.title)
                                        .font(TMFont.serif(.lead))
                                        .foregroundStyle(.tmInk)
                                        .multilineTextAlignment(.leading)
                                }
                            }
                            HStack(spacing: 4) {
                                Text("\(credit.author) ·")
                                if let license = URL(string: credit.licenseUrl) {
                                    Link(destination: license) { Text(credit.license).underline() }
                                } else {
                                    Text(credit.license)
                                }
                            }
                            .tmMeta()
                            .foregroundStyle(.tmMuted)
                        }
                    }
                }
                Text("Mapas: © Apple y sus proveedores de datos.")
                    .tmMeta()
                    .foregroundStyle(.tmMuted)
                Text("Tipografías: Gilda Display y Outfit, con licencia SIL Open Font License 1.1.")
                    .tmMeta()
                    .foregroundStyle(.tmMuted)
            }
            .padding(TMSpacing.margin)
        }
        .tmScreen()
        .tmInlineTitle("Créditos de fotos")
    }
}
