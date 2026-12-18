//
//  PlaceCategory.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import Foundation

/// Categorías principales de lugares en Tequisquiapan
nonisolated enum PlaceCategory: String, Codable, CaseIterable {
    case turistico = "Sitios Turísticos"
    case experiencias = "Experiencias"
    case gastronomia = "Gastronomía"
    case hospedaje = "Hospedaje"
    case eventos = "Eventos"
    case compras = "Compras"
    case rutas = "Rutas"
    
    // El `rawValue` se queda como está: SwiftData lo guarda en el teléfono y cambiarlo rompería lo
    // guardado. Lo que se muestra sale de `label`, igual que `CATEGORIES` de web/lib/data.ts.

    /// Nombre de la categoría, el mismo que en la web.
    var label: String { rawValue }

    /// Segmento de la URL de la categoría en la web (`/lugares/<slug>`).
    var slug: String {
        switch self {
        case .turistico: "sitios-turisticos"
        default: dbCode
        }
    }

    /// Una línea que dice qué hay en la categoría (`blurb` de la web).
    var blurb: String {
        switch self {
        case .turistico: "Plazas, templos y monumentos del pueblo."
        case .experiencias: "Viñedos, queserías, balnearios, globo aerostático y talleres."
        case .gastronomia: "Restaurantes, cafés, antojitos y bares."
        case .hospedaje: "Hoteles, posadas y hoteles boutique."
        case .eventos: "Festivales, ferias y exposiciones."
        case .compras: "Mercados, artesanías y cestería."
        case .rutas: "Recorridos a pie, en bici y por los viñedos."
        }
    }

    /// Ícono pequeño para el pin del mapa y los atajos de Siri (nunca como tarjeta con ícono arriba).
    var icon: String {
        switch self {
        case .turistico: "building.columns"
        case .experiencias: "sparkles"
        case .gastronomia: "fork.knife"
        case .hospedaje: "bed.double"
        case .eventos: "calendar"
        case .compras: "bag"
        case .rutas: "map"
        }
    }

    /// Código corto del API ("turistico").
    var dbCode: String {
        switch self {
        case .turistico: "turistico"
        case .experiencias: "experiencias"
        case .gastronomia: "gastronomia"
        case .hospedaje: "hospedaje"
        case .eventos: "eventos"
        case .compras: "compras"
        case .rutas: "rutas"
        }
    }

    /// Las categorías que tienen lugares (en la base no hay lugares de "Eventos" ni "Rutas": esas
    /// secciones son la agenda y las rutas temáticas).
    static let browsable: [PlaceCategory] = [.turistico, .experiencias, .gastronomia, .hospedaje, .compras]
}

extension PlaceCategory {
    /// El API guarda el código corto (p.ej. "turistico"), no el rawValue de despliegue.
    nonisolated init?(dbValue: String) {
        switch dbValue {
        case "turistico": self = .turistico
        case "experiencias": self = .experiencias
        case "gastronomia": self = .gastronomia
        case "hospedaje": self = .hospedaje
        case "eventos": self = .eventos
        case "compras": self = .compras
        case "rutas": self = .rutas
        default: return nil
        }
    }
}

/// Subcategorías en plural para filtros y menús ("Viñedos", no "Viñedo"): `SUBCATEGORY_PLURALS` de
/// web/lib/data.ts. Lo que no esté aquí se muestra tal cual viene de la base.
enum Subcategory {
    private static let plurals: [String: String] = [
        "Viñedo": "Viñedos", "Quesería": "Queserías", "Globo Aerostático": "Globo aerostático",
        "Balneario": "Balnearios", "Taller": "Talleres", "Tour": "Tours", "Restaurante": "Restaurantes",
        "Cafetería": "Cafeterías", "Bar": "Bares", "Wine Bar": "Bares de vino", "Pizzería": "Pizzerías",
        "Nevería": "Neverías", "Hotel": "Hoteles", "Hotel Boutique": "Hoteles boutique",
        "Monumento": "Monumentos", "Museo": "Museos", "Parque": "Parques", "Plaza": "Plazas",
        "Templo": "Templos", "Mercado": "Mercados", "Dulcería": "Dulcerías", "Spa": "Spas",
        "Cabañas": "Cabañas", "Glamping": "Glamping", "Casa de renta": "Casas de renta", "Antojitos": "Antojitos", "Mariscos": "Mariscos",
        "Parrilla": "Cortes y parrilla", "Panadería": "Panaderías", "Cervecería": "Cervecerías",
        "Temazcal": "Temazcales", "Cabalgata": "Cabalgatas", "Mina de ópalo": "Minas de ópalo",
        "Granja": "Granjas", "Hacienda": "Haciendas", "Galería": "Galerías",
        "Centro Cultural": "Centros culturales", "Tienda": "Tiendas", "Artesanías": "Artesanías",
        "Naturaleza": "Naturaleza",
    ]

    static func plural(_ key: String) -> String { plurals[key] ?? key }

    /// Subcategorías de una lista, de la más a la menos común (`subcategoriesOf` de la web).
    static func of(_ places: [Place]) -> [(key: String, count: Int)] {
        var counts: [String: Int] = [:]
        for p in places where !p.subcategory.isEmpty { counts[p.subcategory, default: 0] += 1 }
        return counts
            .sorted { $0.value != $1.value ? $0.value > $1.value : $0.key.compare($1.key, locale: Locale(identifier: "es_MX")) == .orderedAscending }
            .map { (key: $0.key, count: $0.value) }
    }
}
