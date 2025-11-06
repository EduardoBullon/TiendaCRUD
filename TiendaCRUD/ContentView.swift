//
//  ContentView.swift
//  TiendaCRUD
//
//  Created by Eduardo Fernando Bullon Vera  on 6/11/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {

    @Environment(\.modelContext) private var modelContext
    
    // Consulta (Query) que trae todos los productos
    @Query(sort: \Producto.nombre) private var productos: [Producto]
    
    // Estado para mostrar/ocultar el formulario
    @State private var mostrarFormularioNuevo = false
    
    // Estado para saber qué producto editar
    @State private var productoAEditar: Producto?

    var body: some View {
        NavigationStack {
            List {
                ForEach(productos) { producto in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(producto.nombre)
                                .font(.headline)
                            Text("Categoría: \(producto.categoria)")
                                .font(.caption)
                        }
                        Spacer()
                        VStack(alignment: .trailing) {
                            Text(String(format: "S/ %.2f", producto.precio))
                                .font(.headline)
                            Text("Stock: \(producto.stock)")
                                .font(.caption)
                        }
                    }
                    .onTapGesture {
                        // Al tocar, preparamos para editar (Paso 7)
                        productoAEditar = producto
                    }
                }
                .onDelete(perform: borrarProductos) // CRUD: "Borrar"
            }
            .navigationTitle("Inventario")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button {
                        mostrarFormularioNuevo = true // CRUD: "Crear"
                    } label: {
                        Label("Añadir Producto", systemImage: "plus")
                    }
                }
            }
            // Hoja para "Crear"
            .sheet(isPresented: $mostrarFormularioNuevo) {
                NuevoProductoView()
            }
            // Hoja para "Actualizar"
            .sheet(item: $productoAEditar) { producto in
                // Esta es la vista del Paso 7
                EditarProductoView(producto: producto)
            }
        }
    }
    
    // Función para "Borrar"
    private func borrarProductos(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(productos[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
