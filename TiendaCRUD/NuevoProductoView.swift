//
//  NuevoProductoView.swift
//  TiendaCRUD
//
//  Created by Eduardo Fernando Bullon Vera  on 6/11/25.
//

import SwiftUI
import SwiftData

struct NuevoProductoView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var nombre: String = ""
    @State private var precio: Double?
    @State private var stock: Int?
    @State private var categoria: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Detalles del Producto")) {
                    TextField("Nombre del producto", text: $nombre)
                    TextField("Categoría", text: $categoria)
                    
                    
                    // Campo de texto para Precio (Double?)
                    TextField("Precio (ej: 19.99)", value: $precio, format: .number.precision(.fractionLength(2)))
                        .keyboardType(.decimalPad)
                    
                    // Campo de texto para Stock (Int?)
                    TextField("Stock (ej: 10)", value: $stock, format: .number)
                        .keyboardType(.numberPad)
                }
            }
            .navigationTitle("Nuevo Producto")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") {
                        guardarProducto()
                        dismiss()
                    }
                    .disabled(nombre.isEmpty)
                }
            }
        }
    }
    
    private func guardarProducto() {

        let nuevoProducto = Producto(
            nombre: nombre,
            precio: precio ?? 0.0, // Si es nil, guarda 0.0
            stock: stock ?? 0,     // Si es nil, guarda 0
            categoria: categoria
        )
        
        modelContext.insert(nuevoProducto)
        try? modelContext.save()
    }
}
