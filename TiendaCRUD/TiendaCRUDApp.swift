//
//  TiendaCRUDApp.swift
//  TiendaCRUD
//
//  Created by Eduardo Fernando Bullon Vera  on 6/11/25.
//

import SwiftUI
import SwiftData

@main
struct TiendaCRUDApp: App {
    
    var body: some Scene {
        WindowGroup {
            ContentView() // La vista principal
        }
        
        .modelContainer(ModelContainerProvider.shared.container)
    }
}
