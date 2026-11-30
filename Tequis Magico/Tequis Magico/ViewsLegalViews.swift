//
//  LegalViews.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//
//  El mismo texto que /privacidad y /terminos de la web (web/app/[lang]/privacidad y terminos). Si
//  cambias uno, cambia el otro: la ficha del App Store apunta a https://tequismagico.com/privacidad.
//

import SwiftUI

struct LegalPrivacyView: View {
    var body: some View {
        LegalPage(
            title: "Aviso de privacidad",
            subtitle: "Conforme a la Ley Federal de Protección de Datos Personales en Posesión de los Particulares (LFPDPPP). Última actualización: noviembre de 2026."
        ) {
            LegalSection(title: "Responsable") {
                "Tequisquiapan Mágico es responsable del tratamiento de los datos personales que se recaben a través de este sitio y de su app."
            }
            LegalSection(title: "Datos que recopilamos") {
                "Este sitio se puede usar sin crear una cuenta ni darnos datos personales. No usamos cookies de publicidad ni de seguimiento."
                "La app para iPhone tampoco pide cuenta. Si usas “Cerca de mí”, tu ubicación se usa solo dentro del teléfono para ordenar los lugares por distancia: no nos llega ni se guarda. Lo que guardas en “Mi viaje” y tus búsquedas recientes también se quedan solo en tu teléfono."
                "Si nos escribes, o si un negocio se registra con nosotros, recibimos los datos que nos compartas: nombre, correo y teléfono."
                "Nuestro servidor registra datos técnicos de cada visita, como la dirección IP y el navegador, para operar y proteger el sitio."
            }
            LegalSection(title: "Para qué usamos tus datos") {
                "Para operar y mejorar el sitio y la app, responder tus mensajes y gestionar la información que publican los negocios."
            }
            LegalSection(title: "Con quién compartimos datos") {
                "No vendemos datos personales. Usamos un proveedor de hospedaje para operar el servicio, bajo sus propias políticas de privacidad."
            }
            LegalSection(title: "Derechos ARCO") {
                "Puedes Acceder, Rectificar, Cancelar u Oponerte al tratamiento de tus datos escribiendo a [hola@tequismagico.com](mailto:hola@tequismagico.com). Responderemos en los plazos que marca la LFPDPPP."
            }
            LegalSection(title: "Cambios a este aviso") {
                "Publicaremos cualquier cambio relevante en tequismagico.com/privacidad."
            }
        }
    }
}

struct LegalTermsView: View {
    var body: some View {
        LegalPage(title: "Términos de uso", subtitle: "Última actualización: noviembre de 2026.") {
            LegalSection(title: "1. Qué es Tequisquiapan Mágico") {
                "Es una guía turística de Tequisquiapan, Querétaro, con lugares de interés, negocios locales y eventos. La información la proporcionan los negocios o se recopila de fuentes públicas, y puede cambiar sin previo aviso (horarios, precios, disponibilidad)."
            }
            LegalSection(title: "2. Información de terceros") {
                "Mostramos información de negocios y organizadores independientes. No somos parte de ninguna compra, reservación o servicio que contrates con ellos y no respondemos por lo que ofrezcan. Te recomendamos confirmar horarios y precios directamente con cada lugar."
            }
            LegalSection(title: "3. Contenido de negocios") {
                "Los negocios que administren su información son responsables de que sea veraz y de tener los derechos de las fotos que publiquen. Podemos retirar contenido falso, ofensivo o que infrinja derechos de terceros."
            }
            LegalSection(title: "4. Propiedad intelectual") {
                "El diseño, la marca y el código son de Tequisquiapan Mágico. Las fotos usan licencias Creative Commons con atribución (ver Créditos de fotos) o son del negocio correspondiente."
            }
            LegalSection(title: "5. Limitación de responsabilidad") {
                "La app y el sitio se ofrecen “tal cual”. No garantizamos que la información esté siempre actualizada o libre de errores. El uso de rutas y direcciones es bajo tu propio riesgo."
            }
            LegalSection(title: "6. Contacto") {
                "Dudas o correcciones: [hola@tequismagico.com](mailto:hola@tequismagico.com)."
            }
        }
    }
}

private struct LegalPage<Content: View>: View {
    let title: String
    let subtitle: String
    @ViewBuilder let content: Content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                VStack(alignment: .leading, spacing: 12) {
                    Text(title).tmDisplay().fixedSize(horizontal: false, vertical: true)
                    Text(subtitle).tmBody().foregroundStyle(.tmMuted).fixedSize(horizontal: false, vertical: true)
                }
                content
            }
            .padding(TMSpacing.margin)
        }
        .tmScreen()
        .tmInlineTitle(title)
    }
}

private struct LegalSection: View {
    let title: String
    let paragraphs: [String]

    init(title: String, @ParagraphsBuilder _ paragraphs: () -> [String]) {
        self.title = title
        self.paragraphs = paragraphs()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title).font(TMFont.serif(.lead)).accessibilityAddTraits(.isHeader)
            ForEach(paragraphs, id: \.self) { GuideParagraph(text: $0) }
        }
    }
}

@resultBuilder
private enum ParagraphsBuilder {
    static func buildBlock(_ parts: String...) -> [String] { parts }
}

#Preview {
    NavigationStack {
        LegalPrivacyView()
    }
}
