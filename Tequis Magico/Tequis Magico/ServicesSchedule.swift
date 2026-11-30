//
//  ServicesSchedule.swift
//  Tequis Magico
//
//  Port de web/lib/schedule.ts: `schedule_json` es texto libre por día ({"lunes":"9:00–18:00",
//  "martes":"cerrado", ...}). Aquí se ordena para mostrarlo y se intenta entender para decir "Abierto
//  ahora"; si un día no se puede interpretar (horarios de misa, por ejemplo), no se muestra el estado.
//  Si cambias las reglas, cámbialas también en la web para que las dos digan lo mismo.
//

import Foundation

nonisolated enum Schedule {
    private static let days: [(label: String, aliases: [String])] = [
        ("Lunes", ["lunes"]),
        ("Martes", ["martes"]),
        ("Miércoles", ["miercoles", "miércoles"]),
        ("Jueves", ["jueves"]),
        ("Viernes", ["viernes"]),
        ("Sábado", ["sabado", "sábado"]),
        ("Domingo", ["domingo"]),
    ]

    /// Días con su horario, en orden de lunes a domingo.
    static func entries(_ schedule: [String: String]?) -> [(day: String, hours: String)] {
        guard let schedule else { return [] }
        let lower = Dictionary(schedule.map { ($0.key.lowercased(), $0.value) }, uniquingKeysWith: { a, _ in a })
        return days.compactMap { d in
            d.aliases.lazy.compactMap { lower[$0] }.first.map { (day: d.label, hours: $0) }
        }
    }

    private struct Range { var open: Int; var close: Int } // minutos desde medianoche

    private static let time = #"(\d{1,2})(?::(\d{2}))?\s*(a\.?\s?m\.?|p\.?\s?m\.?)?"#
    private static let rangeRegex = try! NSRegularExpression(pattern: "^\(time)\\s*(?:–|—|-|a)\\s*\(time)$", options: [.caseInsensitive])

    private static func minutes(_ h: String, _ m: String?, _ meridiem: String?) -> Int {
        var hours = Int(h) ?? 0
        let mer = meridiem?.lowercased().filter { $0 == "a" || $0 == "p" }
        if mer == "p" && hours < 12 { hours += 12 }
        if mer == "a" && hours == 12 { hours = 0 }
        return hours * 60 + (m.flatMap { Int($0) } ?? 0)
    }

    /// `nil` = no se pudo interpretar; `[]` = cerrado ese día.
    private static func parse(_ text: String) -> [Range]? {
        let value = text.trimmingCharacters(in: .whitespaces).lowercased()
        if value.hasPrefix("cerrado") { return [] }
        if value.range(of: #"24\s*h"#, options: .regularExpression) != nil { return [Range(open: 0, close: 24 * 60)] }
        let parts = value.components(separatedBy: .init(charactersIn: ",;/"))
            .flatMap { $0.components(separatedBy: " y ") }
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
        var ranges: [Range] = []
        for part in parts {
            let ns = part as NSString
            guard let m = rangeRegex.firstMatch(in: part, range: NSRange(location: 0, length: ns.length)) else { return nil }
            func group(_ i: Int) -> String? {
                let r = m.range(at: i)
                return r.location == NSNotFound ? nil : ns.substring(with: r)
            }
            // Si solo el cierre trae pm: "1:00 – 6:00 pm" abre a la 1 pm, "11:00 – 6:00 pm" a las 11 am.
            var openMeridiem = group(3)
            if openMeridiem == nil, let closeMer = group(6), closeMer.lowercased().contains("p"),
               (Int(group(1) ?? "") ?? 0) <= (Int(group(4) ?? "") ?? 0) {
                openMeridiem = "pm"
            }
            let open = minutes(group(1)!, group(2), openMeridiem)
            var close = minutes(group(4)!, group(5), group(6))
            if close == 0 { close = 24 * 60 }
            if close <= open { close += 24 * 60 } // cruza medianoche
            ranges.append(Range(open: open, close: close))
        }
        return ranges.isEmpty ? nil : ranges
    }

    struct OpenState {
        var isOpen: Bool
        var label: String
    }

    /// Estado en este momento, en hora de Tequisquiapan.
    static func openState(_ schedule: [String: String]?, now: Date = Date()) -> OpenState? {
        guard let schedule else { return nil }
        let lower = Dictionary(schedule.map { ($0.key.lowercased(), $0.value) }, uniquingKeysWith: { a, _ in a })
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "America/Mexico_City")!
        let comps = calendar.dateComponents([.weekday, .hour, .minute], from: now)
        let nowMinutes = (comps.hour ?? 0) * 60 + (comps.minute ?? 0)
        let todayIndex = ((comps.weekday ?? 1) + 5) % 7 // domingo=1 → 6, lunes=2 → 0

        func rangesFor(_ index: Int) -> [Range]? {
            let day = days[(index + 7) % 7]
            // Un día que no aparece en el horario se toma como cerrado solo si el resto sí se entiende.
            guard let raw = day.aliases.lazy.compactMap({ lower[$0] }).first else { return [] }
            return parse(raw)
        }

        guard let today = rangesFor(todayIndex) else { return nil }
        let yesterday = rangesFor(todayIndex - 1)
        func fmt(_ m: Int) -> String {
            let mm = m % (24 * 60)
            return "\(mm / 60):\(String(format: "%02d", mm % 60))"
        }

        if let spill = yesterday?.first(where: { $0.close > 24 * 60 && nowMinutes < $0.close - 24 * 60 }) {
            return OpenState(isOpen: true, label: "Abierto ahora · cierra a las \(fmt(spill.close))")
        }
        if let current = today.first(where: { nowMinutes >= $0.open && nowMinutes < $0.close }) {
            return OpenState(isOpen: true, label: "Abierto ahora · cierra a las \(fmt(current.close))")
        }
        if let next = today.first(where: { $0.open > nowMinutes }) {
            return OpenState(isOpen: false, label: "Cerrado ahora · abre a las \(fmt(next.open))")
        }
        return OpenState(isOpen: false, label: "Cerrado ahora")
    }
}
