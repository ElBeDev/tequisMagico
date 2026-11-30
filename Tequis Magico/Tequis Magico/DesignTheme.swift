//
//  DesignTheme.swift
//  Tequis Magico
//
//  El mismo sistema de diseño que tequismagico.com (web/app/globals.css): paleta de cantera y
//  viñedo, Gilda Display para títulos, Outfit para el texto y seis tamaños de letra. Reglas que
//  vienen de la web (tasteskill v2) y aplican igual aquí: nada de sombras en cosas en reposo, ni
//  bordes o líneas divisorias (se separa con `tmSurface` o con espacio), ni etiquetas en
//  mayúsculas, ni tarjetas con ícono arriba. Fotos con esquinas rectas o en arco de portal;
//  botones redondos.
//

import SwiftUI

// MARK: - Paleta (los mismos hex que globals.css)

extension Color {
    init(hex: UInt32) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}

extension ShapeStyle where Self == Color {
    /// Fondo hueso de cantera.
    static var tmBg: Color { Color(hex: 0xEEEDEA) }
    /// Un paso de tono más oscuro que el fondo: separa sin líneas ni sombras.
    static var tmSurface: Color { Color(hex: 0xE3E1DB) }
    static var tmInk: Color { Color(hex: 0x141412) }
    static var tmMuted: Color { Color(hex: 0x55534F) }
    /// Verde viñedo: el color de acento.
    static var tmGreen: Color { Color(hex: 0x38492A) }
    static var tmStone: Color { Color(hex: 0x777673) }
    static var tmOk: Color { Color(hex: 0x2F6B2A) }
    static var tmOchre: Color { Color(hex: 0xD9A63E) }
    static var tmSage: Color { Color(hex: 0xA3AD94) }
    /// Verde bosque casi negro (bandas oscuras, como el pie de la web).
    static var tmForest: Color { Color(hex: 0x1F2A1A) }
}

// MARK: - Tipografía

/// Seis pasos, como en la web (`small/body/lead/title/head/display`). Cada uno crece con el tamaño de
/// letra que elija la persona en Ajustes (Dynamic Type) por el `relativeTo:`.
enum TMType {
    case small, body, lead, title, head, display

    var size: CGFloat {
        switch self {
        case .small: 14
        case .body: 17
        case .lead: 21
        case .title: 28
        case .head: 36
        case .display: 48
        }
    }

    var textStyle: Font.TextStyle {
        switch self {
        case .small: .footnote
        case .body: .body
        case .lead: .title3
        case .title: .title2
        case .head: .title
        case .display: .largeTitle
        }
    }
}

enum TMFont {
    static let display = "GildaDisplay-Regular"
    static let sans = "Outfit-Regular"
    static let sansMedium = "Outfit-Medium"
    static let sansSemiBold = "Outfit-SemiBold"

    /// Gilda Display: todos los títulos.
    static func serif(_ step: TMType) -> Font {
        .custom(display, size: step.size, relativeTo: step.textStyle)
    }

    /// Outfit: el texto corrido, botones y datos.
    static func sans(_ step: TMType, weight: Weight = .regular) -> Font {
        .custom(weight.name, size: step.size, relativeTo: step.textStyle)
    }

    enum Weight {
        case regular, medium, semibold
        var name: String {
            switch self {
            case .regular: TMFont.sans
            case .medium: TMFont.sansMedium
            case .semibold: TMFont.sansSemiBold
            }
        }
    }
}

extension View {
    /// Título enorme de portada o de ficha (`.display` en la web).
    func tmDisplay() -> some View {
        font(TMFont.serif(.display)).tracking(-0.8).foregroundStyle(.tmInk)
    }

    /// Título de sección (`.heading`).
    func tmHeading() -> some View {
        font(TMFont.serif(.head)).tracking(-0.5).foregroundStyle(.tmInk)
    }

    /// Título de tarjeta, fecha grande o cita (`text-title`).
    func tmTitle() -> some View {
        font(TMFont.serif(.title)).tracking(-0.3)
    }

    /// Nombre de un lugar en tarjeta o renglón (`font-display text-lead`).
    func tmCardTitle() -> some View {
        font(TMFont.serif(.lead)).tracking(-0.2)
    }

    /// Texto destacado bajo un título (`text-lead`, en Outfit).
    func tmLead() -> some View {
        font(TMFont.sans(.lead)).foregroundStyle(.tmMuted)
    }

    func tmBody() -> some View {
        font(TMFont.sans(.body)).lineSpacing(3)
    }

    /// Dato pequeño (categoría, fecha, estado): en minúsculas normales, nunca en mayúsculas espaciadas.
    func tmMeta() -> some View {
        font(TMFont.sans(.small, weight: .medium))
    }
}

// MARK: - Márgenes

enum TMSpacing {
    /// El mismo margen lateral en todas las pantallas (`--margin` de la web en celular).
    static let margin: CGFloat = 20
    /// Espacio entre secciones de una pantalla larga.
    static let section: CGFloat = 56
}

// MARK: - Botones (planos y redondos)

/// Primario: tinta con letra hueso (`.btn`).
struct TMPrimaryButtonStyle: ButtonStyle {
    var fullWidth = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(TMFont.sans(.body, weight: .medium))
            .padding(.horizontal, 24)
            .padding(.vertical, 14)
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .foregroundStyle(.tmBg)
            .background(.tmInk, in: Capsule())
            .opacity(configuration.isPressed ? 0.8 : 1)
            .contentShape(Capsule())
    }
}

/// Secundario: un paso de tono sobre lo que tenga detrás (`.btn-outline`).
struct TMSecondaryButtonStyle: ButtonStyle {
    var fullWidth = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(TMFont.sans(.body, weight: .medium))
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .foregroundStyle(configuration.isPressed ? .tmBg : .tmInk)
            .background(configuration.isPressed ? Color.tmInk : Color.tmInk.opacity(0.08), in: Capsule())
            .contentShape(Capsule())
    }
}

extension ButtonStyle where Self == TMPrimaryButtonStyle {
    static var tmPrimary: TMPrimaryButtonStyle { TMPrimaryButtonStyle() }
    static var tmPrimaryWide: TMPrimaryButtonStyle { TMPrimaryButtonStyle(fullWidth: true) }
}

extension ButtonStyle where Self == TMSecondaryButtonStyle {
    static var tmSecondary: TMSecondaryButtonStyle { TMSecondaryButtonStyle() }
    static var tmSecondaryWide: TMSecondaryButtonStyle { TMSecondaryButtonStyle(fullWidth: true) }
}

/// Filtro redondo (categorías, tipos). Seleccionado va en tinta; si no, en `tmSurface`.
struct TMChip: View {
    let title: String
    var isSelected = false
    var systemImage: String?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if let systemImage {
                    Image(systemName: systemImage).font(.system(size: 13, weight: .semibold))
                }
                Text(title)
            }
            .font(TMFont.sans(.small, weight: .medium))
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .foregroundStyle(isSelected ? .tmBg : .tmInk)
            .background(isSelected ? Color.tmInk : Color.tmSurface, in: Capsule())
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - Formas

/// Arco de medio punto, como los portales de cantera de la plaza: la única forma que lleva una foto
/// además del rectángulo (`rounded-t-[999px]` de la web).
struct ArchShape: Shape {
    func path(in rect: CGRect) -> Path {
        let radius = rect.width / 2
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + radius))
        path.addArc(
            center: CGPoint(x: rect.midX, y: rect.minY + radius),
            radius: radius,
            startAngle: .degrees(180),
            endAngle: .degrees(0),
            clockwise: false
        )
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

// MARK: - Encabezado de sección

/// Título de sección en Gilda con un link opcional a la derecha ("Ver todo").
struct TMSectionTitle<Trailing: View>: View {
    let title: String
    let trailing: Trailing

    init(_ title: String, @ViewBuilder trailing: () -> Trailing) {
        self.title = title
        self.trailing = trailing()
    }

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .tmHeading()
                .fixedSize(horizontal: false, vertical: true)
                .lineLimit(2)
            Spacer(minLength: 12)
            trailing
        }
        .padding(.horizontal, TMSpacing.margin)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isHeader)
    }
}

extension TMSectionTitle where Trailing == EmptyView {
    init(_ title: String) {
        self.title = title
        self.trailing = EmptyView()
    }
}

/// Link pequeño subrayado a la derecha de un título ("Ver todo").
struct TMMoreLink: View {
    let title: String

    var body: some View {
        Text(title)
            .font(TMFont.sans(.small, weight: .medium))
            .underline()
            .foregroundStyle(.tmInk)
    }
}

// MARK: - Títulos de pantalla

/// Título de una pantalla principal en Gilda, como el `PageIntro` de la web. Va como primer elemento del
/// contenido: la barra de iOS 26 no respeta una letra propia en los títulos grandes.
struct TMPageHeader: View {
    let title: String
    var lead: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .tmDisplay()
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            if let lead {
                Text(lead)
                    .tmLead()
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, TMSpacing.margin)
    }
}

extension View {
    /// Pantalla principal de una pestaña: la barra va sin texto (el título lo pone `TMPageHeader`), pero
    /// `navigationTitle` se queda para el botón de regreso y VoiceOver.
    func tmRootTitle(_ title: String) -> some View {
        navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) { Color.clear.frame(width: 1, height: 1).accessibilityHidden(true) }
            }
    }

    /// Pantalla de detalle: el título en la barra, en Gilda y en un renglón.
    func tmInlineTitle(_ title: String) -> some View {
        navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(title)
                        .font(.custom(TMFont.display, size: 19, relativeTo: .headline))
                        .foregroundStyle(.tmInk)
                        .lineLimit(1)
                        .accessibilityAddTraits(.isHeader)
                }
            }
    }
}

// MARK: - Barras de navegación y pestañas con la paleta

enum TMAppearance {
    /// Fuentes y colores de las barras de UIKit (títulos de navegación, botón atrás).
    static func apply() {
        let nav = UINavigationBarAppearance()
        nav.configureWithOpaqueBackground()
        nav.backgroundColor = UIColor(Color.tmBg)
        nav.shadowColor = .clear
        let ink = UIColor(Color.tmInk)
        if let large = UIFont(name: TMFont.display, size: 34) {
            nav.largeTitleTextAttributes = [
                .font: UIFontMetrics(forTextStyle: .largeTitle).scaledFont(for: large),
                .foregroundColor: ink,
            ]
        }
        if let inline = UIFont(name: TMFont.display, size: 19) {
            nav.titleTextAttributes = [
                .font: UIFontMetrics(forTextStyle: .headline).scaledFont(for: inline),
                .foregroundColor: ink,
            ]
        }
        let scrolled = nav.copy()
        UINavigationBar.appearance().standardAppearance = nav
        UINavigationBar.appearance().compactAppearance = nav
        UINavigationBar.appearance().scrollEdgeAppearance = scrolled
    }
}
