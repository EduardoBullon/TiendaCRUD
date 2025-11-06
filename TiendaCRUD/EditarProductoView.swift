//
//  EditarProductoView.swift
//  TiendaCRUD
//
//  Created by Eduardo Fernando Bullon Vera  on 6/11/25.
//

import SwiftUI
import SwiftData

struct EditarProductoView: View {
    
    // El 'producto' que nos pasaron para editar
    @Bindable var producto: Producto
    
    @Environment(\.dismiss) private var dismiss
    
    // Formateadores (puedes copiarlos de NuevoProductoView)
    let numberFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        return formatter
    }()
    
    let integerFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .none
        formatter.maximumFractionDigits = 0
        return formatter
    }()
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Editar Producto")) {
                    // Usamos '$producto.nombre' para enlazar directamente al modelo
                    TextField("Nombre del producto", text: $producto.nombre)
                    TextField("Categoría", text: $producto.categoria)
                    
                    TextField("Precio", value: $producto.precio, formatter: numberFormatter)
                        .keyboardType(.decimalPad)
                    
                    TextField("Stock", value: $producto.stock, formatter: integerFormatter)
                        .keyboardType(.numberPad)
                }
            }
            .navigationTitle("Editar")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Hecho") {
                        dismiss()
                    }
                }
            }
        }
    }
}
