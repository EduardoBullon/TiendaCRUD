//
//  ModeloContainerProvider.swift
//  TiendaCRUD
//
//  Created by Eduardo Fernando Bullon Vera  on 6/11/25.
//

import Foundation
import SwiftData

@MainActor
class ModelContainerProvider {
    
    static let shared = ModelContainerProvider()
    
    let container: ModelContainer
    
    private init() {
        
        let schema = Schema([Producto.self])
        
        do {
            // Nombre de tu base de datos
            let config = ModelConfiguration("MiTiendaDB", schema: schema, url: URL.applicationSupportDirectory.appending(path: "MiTiendaDB.sqlite"))
            
            container = try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Error al inicializar ModelContainer: \(error)")
        }
    }
}
