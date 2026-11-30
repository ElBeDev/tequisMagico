//
//  Tequis_MagicoApp.swift
//  Tequis Magico
//
//  Created by Bernardo Ramírez on 02/09/2026.
//

import SwiftUI
import SwiftData

@main
struct Tequis_MagicoApp: App {

    // MARK: - Swift Data Model Container
    // Lo guardado es una copia del API más los favoritos. Si la base del teléfono no abre (una
    // migración que falló, por ejemplo), se borra y se vuelve a crear en vez de cerrar la app al
    // arrancar: el siguiente sync la llena otra vez. Solo se perderían los favoritos.
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([Place.self, Event.self])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        if let container = try? ModelContainer(for: schema, configurations: [configuration]) {
            return container
        }
        let store = configuration.url
        for suffix in ["", "-shm", "-wal"] {
            try? FileManager.default.removeItem(at: URL(fileURLWithPath: store.path(percentEncoded: false) + suffix))
        }
        if let container = try? ModelContainer(for: schema, configurations: [configuration]) {
            return container
        }
        // Último recurso: en memoria, con la copia que viaja en la app.
        return try! ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)])
    }()

    init() {
        TMAppearance.apply()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .font(TMFont.sans(.body))
                .foregroundStyle(.tmInk)
        }
        .modelContainer(sharedModelContainer)
    }
}
